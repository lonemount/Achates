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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ObjectBuilderStyle#width()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.Span#<init>(II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.ObjectBuilderStyle"

achates_tv_class_position _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_word_vertex _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "tricky.Span"

achates_tv_class_position _root_.Ir.doc "tricky.Span"

achates_tv_word_vertex _root_.Ir.doc "tricky.Span"

achates_tv_word_class_closed _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_word_class_closed _root_.Ir.doc "tricky.Span"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#width()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Span#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;" "tricky.Span#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;" "tricky.ObjectBuilderStyle#build()Ltricky/Span;" "tricky.Span#<init>(II)V"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0" ["tricky.ObjectBuilderStyle#build()Ltricky/Span;", "tricky.Span#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") "tricky.Span#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Span#<init>(II)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;" (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;" (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_route_record _root_.Ir.doc "tricky.Span#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") "tricky.Span#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#build()Ltricky/Span;:0") "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#high(I)V:0" ["tricky.ObjectBuilderStyle#high(I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#high(I)V:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#low(I)V:0" ["tricky.ObjectBuilderStyle#low(I)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#low(I)V:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#mark(II)V:0" ["tricky.ObjectBuilderStyle#mark(II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#mark(II)V:0") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#range(II)V:0" ["tricky.ObjectBuilderStyle#high(I)V", "tricky.ObjectBuilderStyle#low(I)V", "tricky.ObjectBuilderStyle#range(II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") 0 4

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#range(II)V:0") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_activation_edge _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#width()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#width()I"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_activation_reach _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" "tricky.ObjectBuilderStyle#range(II)V" "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#run(IIII)I:0" ["tricky.ObjectBuilderStyle#high(I)V", "tricky.ObjectBuilderStyle#low(I)V", "tricky.ObjectBuilderStyle#mark(II)V", "tricky.ObjectBuilderStyle#range(II)V", "tricky.ObjectBuilderStyle#run(IIII)I", "tricky.ObjectBuilderStyle#width()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 1

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 2

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 3

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 4

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 5

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") 0 8

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#width()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#high(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#low(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#mark(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#range(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#width()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#run(IIII)I:0") "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#snapshot()[I:0" ["tricky.ObjectBuilderStyle#snapshot()[I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0") "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I" (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I" (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_route_record _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0") "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#snapshot()[I:0") "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I"

achates_tv_activation_root _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I"

achates_tv_active_leaf "active:tricky.ObjectBuilderStyle#width()I:0" ["tricky.ObjectBuilderStyle#width()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0") "tricky.ObjectBuilderStyle#width()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I" (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I" (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0") "tricky.ObjectBuilderStyle#width()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ObjectBuilderStyle#width()I:0") "tricky.ObjectBuilderStyle#width()I"

achates_tv_words _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I"

achates_tv_activation_root _root_.Ir.doc "tricky.Span#<init>(II)V"

achates_tv_active_leaf "active:tricky.Span#<init>(II)V:0" ["tricky.Span#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:tricky.Span#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.Span#<init>(II)V:0") "tricky.Span#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.Span#<init>(II)V") (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Span#<init>(II)V:0") (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "tricky.Span#<init>(II)V" (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.Span#<init>(II)V" (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "tricky.Span#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "tricky.Span#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Span#<init>(II)V:0") "tricky.Span#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Span#<init>(II)V:0") (achates_tv_active% "active:tricky.Span#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.Span#<init>(II)V:0") "tricky.Span#<init>(II)V"

achates_tv_words _root_.Ir.doc "tricky.Span#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_subclass_index _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_class_node_index _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_class_last _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_tree_root _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_class_fields _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_class_names _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_class_chain _root_.Ir.doc "tricky.Span"

achates_tv_subclass_index _root_.Ir.doc "tricky.Span"

achates_tv_class_node_index _root_.Ir.doc "tricky.Span"

achates_tv_class_last _root_.Ir.doc "tricky.Span"

achates_tv_tree_root _root_.Ir.doc "tricky.Span"

achates_tv_class_fields _root_.Ir.doc "tricky.Span"

achates_tv_class_names _root_.Ir.doc "tricky.Span"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_variant_parent_index _root_.Ir.doc "tricky.Span"

achates_tv_variant_selected _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_variant_selected _root_.Ir.doc "tricky.Span"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.ObjectBuilderStyle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.ObjectBuilderStyle"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "tricky.Span"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "tricky.Span"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "tricky.ObjectBuilderStyle"

achates_tv_value_fields _root_.Ir.doc "tricky.Span"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Span"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectBuilderStyle.snapshot.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ObjectBuilderStyle.snapshot.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ObjectBuilderStyle.snapshot.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;" _root_.tricky.ObjectBuilderStyle.build

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V" _root_.tricky.ObjectBuilderStyle.high

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V" _root_.tricky.ObjectBuilderStyle.low

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V" _root_.tricky.ObjectBuilderStyle.mark

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" _root_.tricky.ObjectBuilderStyle.range

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" _root_.tricky.ObjectBuilderStyle.run

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I" _root_.tricky.ObjectBuilderStyle.snapshot

achates_tv_scalar_entry _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I" _root_.tricky.ObjectBuilderStyle.width

achates_tv_scalar_entry _root_.Ir.doc "tricky.Span#<init>(II)V" _root_.tricky.Span.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Span#<init>(II)V" _root_.tricky.Span.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.Span#<init>(II)V" _root_.tricky.Span.new _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.Span#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem tricky.Span.new.tv : _root_.Sem.tv _root_.Ir.doc "tricky.Span#<init>(II)V" _root_.tricky.Span.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#build()Ltricky/Span;" _root_.tricky.ObjectBuilderStyle.build _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#build()Ltricky/Span;" _root_.tricky.ObjectBuilderStyle.build _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#build()Ltricky/Span;"
-- tv-kinds: call.exact,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.build.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#build()Ltricky/Span;" _root_.tricky.ObjectBuilderStyle.build [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#high(I)V" _root_.tricky.ObjectBuilderStyle.high _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#high(I)V" _root_.tricky.ObjectBuilderStyle.high _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#high(I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.high.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#high(I)V" _root_.tricky.ObjectBuilderStyle.high [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#low(I)V" _root_.tricky.ObjectBuilderStyle.low _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#low(I)V" _root_.tricky.ObjectBuilderStyle.low _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#low(I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.low.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#low(I)V" _root_.tricky.ObjectBuilderStyle.low [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#mark(II)V" _root_.tricky.ObjectBuilderStyle.mark _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#mark(II)V" _root_.tricky.ObjectBuilderStyle.mark _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#mark(II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.mark.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#mark(II)V" _root_.tricky.ObjectBuilderStyle.mark [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#range(II)V" _root_.tricky.ObjectBuilderStyle.range _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#range(II)V" _root_.tricky.ObjectBuilderStyle.range _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#range(II)V"
-- tv-kinds: call.exact,expr.load,place.local,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.range.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#range(II)V" _root_.tricky.ObjectBuilderStyle.range [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#width()I" _root_.tricky.ObjectBuilderStyle.width _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#width()I" _root_.tricky.ObjectBuilderStyle.width _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#width()I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.width.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#width()I" _root_.tricky.ObjectBuilderStyle.width [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#run(IIII)I" _root_.tricky.ObjectBuilderStyle.run _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#run(IIII)I" _root_.tricky.ObjectBuilderStyle.run _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#run(IIII)I"
-- tv-kinds: call.exact,expr.binop,expr.load,op.iadd,place.elem,place.field,place.local,stmt.assign,stmt.call,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.run.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#run(IIII)I" _root_.tricky.ObjectBuilderStyle.run [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#snapshot()[I" _root_.tricky.ObjectBuilderStyle.snapshot _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ObjectBuilderStyle#snapshot()[I" _root_.tricky.ObjectBuilderStyle.snapshot _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.ObjectBuilderStyle#snapshot()[I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.icmpge,place.elem,place.field,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,type.cls
-- tv-covered: yes
theorem tricky.ObjectBuilderStyle.snapshot.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ObjectBuilderStyle#snapshot()[I" _root_.tricky.ObjectBuilderStyle.snapshot [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
