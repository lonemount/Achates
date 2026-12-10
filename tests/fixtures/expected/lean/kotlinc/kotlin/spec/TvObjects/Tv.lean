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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "classes") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Line#<init>(IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Line#dx()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Line#grow(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#scale(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#sum()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Point#swap()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#makeLine(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#makeSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Line"

achates_tv_class_position _root_.Ir.doc "spec.Line"

achates_tv_word_vertex _root_.Ir.doc "spec.Line"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Point"

achates_tv_class_position _root_.Ir.doc "spec.Point"

achates_tv_word_vertex _root_.Ir.doc "spec.Point"

achates_tv_word_class_closed _root_.Ir.doc "spec.Line"

achates_tv_word_class_closed _root_.Ir.doc "spec.Point"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#<init>(IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#dx()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#grow(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#scale(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#sum()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#swap()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#makeLine(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#makeSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Line#<init>(IIII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.Line#<init>(IIII)V" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Line#<init>(IIII)V" "spec.Line#<init>(IIII)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.Line#<init>(IIII)V:0" ["spec.Line#<init>(IIII)V", "spec.Point#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") "spec.Line#<init>(IIII)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") "spec.Point#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#<init>(IIII)V") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Line#<init>(IIII)V" (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Line#<init>(IIII)V" (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_reads _root_.Ir.doc "spec.Line#<init>(IIII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Line#<init>(IIII)V"

achates_tv_route_record _root_.Ir.doc "spec.Line#<init>(IIII)V"

achates_tv_route_record _root_.Ir.doc "spec.Point#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") "spec.Line#<init>(IIII)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") "spec.Point#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#<init>(IIII)V:0") "spec.Line#<init>(IIII)V"

achates_tv_words _root_.Ir.doc "spec.Line#<init>(IIII)V"

achates_tv_activation_root _root_.Ir.doc "spec.Line#dx()I"

achates_tv_active_leaf "active:spec.Line#dx()I:0" ["spec.Line#dx()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Line#dx()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Line#dx()I:0") "spec.Line#dx()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#dx()I") (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#dx()I:0") (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Line#dx()I" (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Line#dx()I" (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_reads _root_.Ir.doc "spec.Line#dx()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Line#dx()I"

achates_tv_route_record _root_.Ir.doc "spec.Line#dx()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#dx()I:0") "spec.Line#dx()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#dx()I:0") (achates_tv_active% "active:spec.Line#dx()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#dx()I:0") "spec.Line#dx()I"

achates_tv_words _root_.Ir.doc "spec.Line#dx()I"

achates_tv_activation_root _root_.Ir.doc "spec.Line#grow(I)V"

achates_tv_active_leaf "active:spec.Line#grow(I)V:0" ["spec.Line#grow(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Line#grow(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Line#grow(I)V:0") "spec.Line#grow(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#grow(I)V") (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#grow(I)V:0") (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Line#grow(I)V" (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Line#grow(I)V" (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Line#grow(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Line#grow(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Line#grow(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#grow(I)V:0") "spec.Line#grow(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#grow(I)V:0") (achates_tv_active% "active:spec.Line#grow(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Line#grow(I)V:0") "spec.Line#grow(I)V"

achates_tv_words _root_.Ir.doc "spec.Line#grow(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Point#<init>()V"

achates_tv_activation_edge _root_.Ir.doc "spec.Point#<init>()V" "spec.Point#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Point#<init>()V" "spec.Point#<init>()V" "spec.Point#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.Point#<init>(I)V" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Point#<init>()V" "spec.Point#<init>(I)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.Point#<init>()V:0" ["spec.Point#<init>()V", "spec.Point#<init>(I)V", "spec.Point#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#<init>()V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Point#<init>()V:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.Point#<init>()V:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.Point#<init>()V:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.Point#<init>()V:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.Point#<init>()V:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>()V"

achates_tv_reached_member (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>()V") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(I)V") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#<init>()V" (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#<init>()V" (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Point#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Point#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Point#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>()V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0") (achates_tv_active% "active:spec.Point#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>()V:0") "spec.Point#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Point#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Point#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.Point#<init>(I)V" "spec.Point#<init>(I)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.Point#<init>(I)V:0" ["spec.Point#<init>(I)V", "spec.Point#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#<init>(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.Point#<init>(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.Point#<init>(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#<init>(I)V:0") "spec.Point#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.Point#<init>(I)V:0") "spec.Point#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(I)V") (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0") (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#<init>(I)V" (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#<init>(I)V" (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Point#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0") "spec.Point#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0") "spec.Point#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0") (achates_tv_active% "active:spec.Point#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#<init>(I)V:0") "spec.Point#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Point#<init>(I)V"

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

achates_tv_activation_root _root_.Ir.doc "spec.Point#scale(I)V"

achates_tv_active_leaf "active:spec.Point#scale(I)V:0" ["spec.Point#scale(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#scale(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#scale(I)V:0") "spec.Point#scale(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#scale(I)V") (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#scale(I)V:0") (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#scale(I)V" (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#scale(I)V" (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Point#scale(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#scale(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Point#scale(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#scale(I)V:0") "spec.Point#scale(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#scale(I)V:0") (achates_tv_active% "active:spec.Point#scale(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#scale(I)V:0") "spec.Point#scale(I)V"

achates_tv_words _root_.Ir.doc "spec.Point#scale(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Point#sum()I"

achates_tv_active_leaf "active:spec.Point#sum()I:0" ["spec.Point#sum()I"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#sum()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#sum()I:0") "spec.Point#sum()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#sum()I") (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#sum()I:0") (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#sum()I" (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#sum()I" (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_reads _root_.Ir.doc "spec.Point#sum()I"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#sum()I"

achates_tv_route_record _root_.Ir.doc "spec.Point#sum()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#sum()I:0") "spec.Point#sum()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#sum()I:0") (achates_tv_active% "active:spec.Point#sum()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#sum()I:0") "spec.Point#sum()I"

achates_tv_words _root_.Ir.doc "spec.Point#sum()I"

achates_tv_activation_root _root_.Ir.doc "spec.Point#swap()V"

achates_tv_active_leaf "active:spec.Point#swap()V:0" ["spec.Point#swap()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Point#swap()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Point#swap()V:0") "spec.Point#swap()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#swap()V") (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#swap()V:0") (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Point#swap()V" (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Point#swap()V" (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_reads _root_.Ir.doc "spec.Point#swap()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Point#swap()V"

achates_tv_route_record _root_.Ir.doc "spec.Point#swap()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#swap()V:0") "spec.Point#swap()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#swap()V:0") (achates_tv_active% "active:spec.Point#swap()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Point#swap()V:0") "spec.Point#swap()V"

achates_tv_words _root_.Ir.doc "spec.Point#swap()V"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" "spec.Point#scale(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" "spec.TvObjectsKt#chain(Lspec/Line;)I" "spec.Point#scale(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" "spec.Point#sum()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" "spec.TvObjectsKt#chain(Lspec/Line;)I" "spec.Point#sum()I"

achates_tv_active_leaf "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0" ["spec.Point#scale(I)V", "spec.Point#sum()I", "spec.TvObjectsKt#chain(Lspec/Line;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.Point#scale(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.Point#sum()I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#scale(I)V") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#sum()I") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.Point#scale(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.Point#sum()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#chain(Lspec/Line;)I:0") "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_active_leaf "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0" ["spec.TvObjectsKt#lineDx(Lspec/Line;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0") "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0") "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#lineDx(Lspec/Line;)I:0") "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;" "spec.TvObjectsKt#make(II)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjectsKt#make(II)Lspec/Point;:0" ["spec.Point#<init>(II)V", "spec.TvObjectsKt#make(II)Lspec/Point;"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;" (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;" (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#make(II)Lspec/Point;:0") "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" "spec.Line#<init>(IIII)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" "spec.TvObjectsKt#makeLine(II)I" "spec.Line#<init>(IIII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" "spec.Line#dx()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" "spec.TvObjectsKt#makeLine(II)I" "spec.Line#dx()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" "spec.Line#<init>(IIII)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjectsKt#makeLine(II)I:0" ["spec.Line#<init>(IIII)V", "spec.Line#dx()I", "spec.Point#<init>(II)V", "spec.TvObjectsKt#makeLine(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.Line#<init>(IIII)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.Line#dx()I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.TvObjectsKt#makeLine(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#<init>(IIII)V") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#dx()I") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.Line#<init>(IIII)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.Line#dx()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.TvObjectsKt#makeLine(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeLine(II)I:0") "spec.TvObjectsKt#makeLine(II)I"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" "spec.Point#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" "spec.TvObjectsKt#makeSum(I)I" "spec.Point#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" "spec.Point#<init>(I)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjectsKt#makeSum(I)I:0" ["spec.Point#<init>(I)V", "spec.Point#<init>(II)V", "spec.TvObjectsKt#makeSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.Point#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.TvObjectsKt#makeSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(I)V") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.Point#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.TvObjectsKt#makeSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#makeSum(I)I:0") "spec.TvObjectsKt#makeSum(I)I"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_active_leaf "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0" ["spec.TvObjectsKt#setX(Lspec/Point;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0") "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V" (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V" (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0") "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#setX(Lspec/Point;I)V:0") "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_active_leaf "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0" ["spec.TvObjectsKt#shift(Lspec/Line;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0") "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V" (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V" (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0") "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#shift(Lspec/Line;I)V:0") "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_active_leaf "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0" ["spec.TvObjectsKt#sumPoint(Lspec/Point;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I" (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I" (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjectsKt#sumPoint(Lspec/Point;)I:0") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_words _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Line"

achates_tv_subclass_index _root_.Ir.doc "spec.Line"

achates_tv_class_node_index _root_.Ir.doc "spec.Line"

achates_tv_class_last _root_.Ir.doc "spec.Line"

achates_tv_tree_root _root_.Ir.doc "spec.Line"

achates_tv_class_fields _root_.Ir.doc "spec.Line"

achates_tv_class_names _root_.Ir.doc "spec.Line"

achates_tv_class_chain _root_.Ir.doc "spec.Point"

achates_tv_subclass_index _root_.Ir.doc "spec.Point"

achates_tv_class_node_index _root_.Ir.doc "spec.Point"

achates_tv_class_last _root_.Ir.doc "spec.Point"

achates_tv_tree_root _root_.Ir.doc "spec.Point"

achates_tv_class_fields _root_.Ir.doc "spec.Point"

achates_tv_class_names _root_.Ir.doc "spec.Point"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Line"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Point"

achates_tv_variant_selected _root_.Ir.doc "spec.Line"

achates_tv_variant_selected _root_.Ir.doc "spec.Point"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Line"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Point"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Point"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Line"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Line"

achates_tv_value_fields _root_.Ir.doc "spec.Point"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Line#<init>(IIII)V" _root_.spec.Line.new

achates_tv_scalar_entry _root_.Ir.doc "spec.Line#dx()I" _root_.spec.Line.dx

achates_tv_scalar_entry _root_.Ir.doc "spec.Line#grow(I)V" _root_.spec.Line.grow

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#<init>()V" _root_.spec.Point.new__V

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#<init>(I)V" _root_.spec.Point.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#<init>(II)V" _root_.spec.Point.new_II_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#scale(I)V" _root_.spec.Point.scale

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#sum()I" _root_.spec.Point.sum

achates_tv_scalar_entry _root_.Ir.doc "spec.Point#swap()V" _root_.spec.Point.swap

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" _root_.spec.TvObjectsKt.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I" _root_.spec.TvObjectsKt.lineDx

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;" _root_.spec.TvObjectsKt.make

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" _root_.spec.TvObjectsKt.makeLine

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" _root_.spec.TvObjectsKt.makeSum

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V" _root_.spec.TvObjectsKt.setX

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V" _root_.spec.TvObjectsKt.shift

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I" _root_.spec.TvObjectsKt.sumPoint

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(II)V" _root_.spec.Point.new_II_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(II)V" _root_.spec.Point.new_II_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Point.new_II_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#<init>(II)V" _root_.spec.Point.new_II_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#<init>(IIII)V" _root_.spec.Line.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#<init>(IIII)V" _root_.spec.Line.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Line#<init>(IIII)V"
-- tv-kinds: call.exact,constructor,expr.load,expr.new,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Line.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Line#<init>(IIII)V" _root_.spec.Line.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#dx()I" _root_.spec.Line.dx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#dx()I" _root_.spec.Line.dx _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Line#dx()I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Line.dx.tv : _root_.Sem.tv _root_.Ir.doc "spec.Line#dx()I" _root_.spec.Line.dx [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#grow(I)V" _root_.spec.Line.grow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Line#grow(I)V" _root_.spec.Line.grow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Line#grow(I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Line.grow.tv : _root_.Sem.tv _root_.Ir.doc "spec.Line#grow(I)V" _root_.spec.Line.grow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(I)V" _root_.spec.Point.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>(I)V" _root_.spec.Point.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#<init>(I)V"
-- tv-kinds: call.exact,constructor,expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.call,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Point.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#<init>(I)V" _root_.spec.Point.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>()V" _root_.spec.Point.new__V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#<init>()V" _root_.spec.Point.new__V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#<init>()V"
-- tv-kinds: call.exact,constructor,expr.const,expr.load,place.local,stmt.call,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Point.new__V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#<init>()V" _root_.spec.Point.new__V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#scale(I)V" _root_.spec.Point.scale _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#scale(I)V" _root_.spec.Point.scale _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#scale(I)V"
-- tv-kinds: expr.binop,expr.load,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Point.scale.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#scale(I)V" _root_.spec.Point.scale [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#sum()I" _root_.spec.Point.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#sum()I" _root_.spec.Point.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#sum()I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.Point.sum.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#sum()I" _root_.spec.Point.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#swap()V" _root_.spec.Point.swap _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Point#swap()V" _root_.spec.Point.swap _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Point#swap()V"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Point.swap.tv : _root_.Sem.tv _root_.Ir.doc "spec.Point#swap()V" _root_.spec.Point.swap [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#chain(Lspec/Line;)I" _root_.spec.TvObjectsKt.chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#chain(Lspec/Line;)I" _root_.spec.TvObjectsKt.chain _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#chain(Lspec/Line;)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvObjectsKt.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#chain(Lspec/Line;)I" _root_.spec.TvObjectsKt.chain [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#lineDx(Lspec/Line;)I" _root_.spec.TvObjectsKt.lineDx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#lineDx(Lspec/Line;)I" _root_.spec.TvObjectsKt.lineDx _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#lineDx(Lspec/Line;)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjectsKt.lineDx.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#lineDx(Lspec/Line;)I" _root_.spec.TvObjectsKt.lineDx [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#make(II)Lspec/Point;" _root_.spec.TvObjectsKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#make(II)Lspec/Point;" _root_.spec.TvObjectsKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#make(II)Lspec/Point;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjectsKt.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#make(II)Lspec/Point;" _root_.spec.TvObjectsKt.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#makeLine(II)I" _root_.spec.TvObjectsKt.makeLine _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#makeLine(II)I" _root_.spec.TvObjectsKt.makeLine _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#makeLine(II)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjectsKt.makeLine.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#makeLine(II)I" _root_.spec.TvObjectsKt.makeLine [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#makeSum(I)I" _root_.spec.TvObjectsKt.makeSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#makeSum(I)I" _root_.spec.TvObjectsKt.makeSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#makeSum(I)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjectsKt.makeSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#makeSum(I)I" _root_.spec.TvObjectsKt.makeSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#setX(Lspec/Point;I)V" _root_.spec.TvObjectsKt.setX _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#setX(Lspec/Point;I)V" _root_.spec.TvObjectsKt.setX _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#setX(Lspec/Point;I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvObjectsKt.setX.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#setX(Lspec/Point;I)V" _root_.spec.TvObjectsKt.setX [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#shift(Lspec/Line;I)V" _root_.spec.TvObjectsKt.shift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#shift(Lspec/Line;I)V" _root_.spec.TvObjectsKt.shift _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#shift(Lspec/Line;I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvObjectsKt.shift.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#shift(Lspec/Line;I)V" _root_.spec.TvObjectsKt.shift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I" _root_.spec.TvObjectsKt.sumPoint _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjectsKt#sumPoint(Lspec/Point;)I" _root_.spec.TvObjectsKt.sumPoint _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjectsKt#sumPoint(Lspec/Point;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjectsKt.sumPoint.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjectsKt#sumPoint(Lspec/Point;)I" _root_.spec.TvObjectsKt.sumPoint [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
