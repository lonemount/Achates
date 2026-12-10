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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#makeLine(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#makeSum(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#nullLocal(Z)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvObjects#sumPoint(Lspec/Point;)I"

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

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#makeLine(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#makeSum(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#nullLocal(Z)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#sumPoint(Lspec/Point;)I"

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

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" "spec.Point#scale(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" "spec.TvObjects#chain(Lspec/Line;)I" "spec.Point#scale(I)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" "spec.Point#sum()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" "spec.TvObjects#chain(Lspec/Line;)I" "spec.Point#sum()I"

achates_tv_active_leaf "active:spec.TvObjects#chain(Lspec/Line;)I:0" ["spec.Point#scale(I)V", "spec.Point#sum()I", "spec.TvObjects#chain(Lspec/Line;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.Point#scale(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.Point#sum()I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#scale(I)V") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#sum()I") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.Point#scale(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.Point#sum()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#chain(Lspec/Line;)I:0") "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_words _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_active_leaf "active:spec.TvObjects#lineDx(Lspec/Line;)I:0" ["spec.TvObjects#lineDx(Lspec/Line;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0") "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I" (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0") "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#lineDx(Lspec/Line;)I:0") "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_words _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;" "spec.TvObjects#make(II)Lspec/Point;" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjects#make(II)Lspec/Point;:0" ["spec.Point#<init>(II)V", "spec.TvObjects#make(II)Lspec/Point;"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;" (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;" (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#make(II)Lspec/Point;:0") "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_words _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#makeLine(II)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#makeLine(II)I" "spec.Line#<init>(IIII)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#makeLine(II)I" "spec.TvObjects#makeLine(II)I" "spec.Line#<init>(IIII)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#makeLine(II)I" "spec.Line#dx()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#makeLine(II)I" "spec.TvObjects#makeLine(II)I" "spec.Line#dx()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#makeLine(II)I" "spec.Line#<init>(IIII)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjects#makeLine(II)I:0" ["spec.Line#<init>(IIII)V", "spec.Line#dx()I", "spec.Point#<init>(II)V", "spec.TvObjects#makeLine(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 3

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.Line#<init>(IIII)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.Line#dx()I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.TvObjects#makeLine(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#<init>(IIII)V") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Line#dx()I") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#makeLine(II)I") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#makeLine(II)I" (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#makeLine(II)I" (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#makeLine(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#makeLine(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#makeLine(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.Line#<init>(IIII)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.Line#dx()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.TvObjects#makeLine(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeLine(II)I:0") "spec.TvObjects#makeLine(II)I"

achates_tv_words _root_.Ir.doc "spec.TvObjects#makeLine(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#makeSum(I)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#makeSum(I)I" "spec.Point#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#makeSum(I)I" "spec.TvObjects#makeSum(I)I" "spec.Point#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#makeSum(I)I" "spec.Point#<init>(I)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjects#makeSum(I)I:0" ["spec.Point#<init>(I)V", "spec.Point#<init>(II)V", "spec.TvObjects#makeSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.Point#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.TvObjects#makeSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(I)V") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#makeSum(I)I") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#makeSum(I)I" (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#makeSum(I)I" (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#makeSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#makeSum(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#makeSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.Point#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.TvObjects#makeSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#makeSum(I)I:0") "spec.TvObjects#makeSum(I)I"

achates_tv_words _root_.Ir.doc "spec.TvObjects#makeSum(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" "spec.TvObjects#nullLocal(Z)I" "spec.Point#<init>(II)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" "spec.Point#sum()I"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" "spec.TvObjects#nullLocal(Z)I" "spec.Point#sum()I"

achates_tv_active_leaf "active:spec.TvObjects#nullLocal(Z)I:0" ["spec.Point#<init>(II)V", "spec.Point#sum()I", "spec.TvObjects#nullLocal(Z)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") 0 4

achates_tv_order (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.Point#sum()I"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.TvObjects#nullLocal(Z)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#sum()I") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.Point#sum()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.TvObjects#nullLocal(Z)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocal(Z)I:0") "spec.TvObjects#nullLocal(Z)I"

achates_tv_words _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_activation_edge _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V" "spec.Point#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V" "spec.TvObjects#nullLocalWrite(ZI)V" "spec.Point#<init>(II)V"

achates_tv_active_leaf "active:spec.TvObjects#nullLocalWrite(ZI)V:0" ["spec.Point#<init>(II)V", "spec.TvObjects#nullLocalWrite(ZI)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") "spec.Point#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Point#<init>(II)V") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V" (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V" (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") "spec.Point#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#nullLocalWrite(ZI)V:0") "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_words _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_active_leaf "active:spec.TvObjects#setX(Lspec/Point;I)V:0" ["spec.TvObjects#setX(Lspec/Point;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0") "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V" (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V" (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0") "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#setX(Lspec/Point;I)V:0") "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_words _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_active_leaf "active:spec.TvObjects#shift(Lspec/Line;I)V:0" ["spec.TvObjects#shift(Lspec/Line;I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0") "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V" (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V" (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0") "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#shift(Lspec/Line;I)V:0") "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_words _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V"

achates_tv_activation_root _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_active_leaf "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0" ["spec.TvObjects#sumPoint(Lspec/Point;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0") "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I" (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I" (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_route_record _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0") "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvObjects#sumPoint(Lspec/Point;)I:0") "spec.TvObjects#sumPoint(Lspec/Point;)I"

achates_tv_words _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I"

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

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" _root_.spec.TvObjects.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I" _root_.spec.TvObjects.lineDx

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;" _root_.spec.TvObjects.make

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#makeLine(II)I" _root_.spec.TvObjects.makeLine

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#makeSum(I)I" _root_.spec.TvObjects.makeSum

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" _root_.spec.TvObjects.nullLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V" _root_.spec.TvObjects.nullLocalWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V" _root_.spec.TvObjects.setX

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V" _root_.spec.TvObjects.shift

achates_tv_scalar_entry _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I" _root_.spec.TvObjects.sumPoint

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

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#chain(Lspec/Line;)I" _root_.spec.TvObjects.chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#chain(Lspec/Line;)I" _root_.spec.TvObjects.chain _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#chain(Lspec/Line;)I"
-- tv-kinds: call.exact,expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvObjects.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#chain(Lspec/Line;)I" _root_.spec.TvObjects.chain [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#lineDx(Lspec/Line;)I" _root_.spec.TvObjects.lineDx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#lineDx(Lspec/Line;)I" _root_.spec.TvObjects.lineDx _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#lineDx(Lspec/Line;)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjects.lineDx.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#lineDx(Lspec/Line;)I" _root_.spec.TvObjects.lineDx [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#make(II)Lspec/Point;" _root_.spec.TvObjects.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#make(II)Lspec/Point;" _root_.spec.TvObjects.make _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#make(II)Lspec/Point;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjects.make.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#make(II)Lspec/Point;" _root_.spec.TvObjects.make [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#makeLine(II)I" _root_.spec.TvObjects.makeLine _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#makeLine(II)I" _root_.spec.TvObjects.makeLine _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#makeLine(II)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjects.makeLine.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#makeLine(II)I" _root_.spec.TvObjects.makeLine [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#makeSum(I)I" _root_.spec.TvObjects.makeSum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#makeSum(I)I" _root_.spec.TvObjects.makeSum _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#makeSum(I)I"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjects.makeSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#makeSum(I)I" _root_.spec.TvObjects.makeSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#nullLocal(Z)I" _root_.spec.TvObjects.nullLocal _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#nullLocal(Z)I" _root_.spec.TvObjects.nullLocal _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#nullLocal(Z)I"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.conv,expr.load,expr.new,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.cls
-- tv-covered: yes
theorem spec.TvObjects.nullLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#nullLocal(Z)I" _root_.spec.TvObjects.nullLocal [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#nullLocalWrite(ZI)V" _root_.spec.TvObjects.nullLocalWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#nullLocalWrite(ZI)V" _root_.spec.TvObjects.nullLocalWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#nullLocalWrite(ZI)V"
-- tv-kinds: call.exact,cond.cmp,expr.const,expr.conv,expr.load,expr.new,op.icmpeq,op.ofBool,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.cls
-- tv-covered: yes
theorem spec.TvObjects.nullLocalWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#nullLocalWrite(ZI)V" _root_.spec.TvObjects.nullLocalWrite [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#setX(Lspec/Point;I)V" _root_.spec.TvObjects.setX _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#setX(Lspec/Point;I)V" _root_.spec.TvObjects.setX _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#setX(Lspec/Point;I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvObjects.setX.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#setX(Lspec/Point;I)V" _root_.spec.TvObjects.setX [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#shift(Lspec/Line;I)V" _root_.spec.TvObjects.shift _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#shift(Lspec/Line;I)V" _root_.spec.TvObjects.shift _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#shift(Lspec/Line;I)V"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.TvObjects.shift.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#shift(Lspec/Line;I)V" _root_.spec.TvObjects.shift [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#sumPoint(Lspec/Point;)I" _root_.spec.TvObjects.sumPoint _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvObjects#sumPoint(Lspec/Point;)I" _root_.spec.TvObjects.sumPoint _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.TvObjects#sumPoint(Lspec/Point;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.TvObjects.sumPoint.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvObjects#sumPoint(Lspec/Point;)I" _root_.spec.TvObjects.sumPoint [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
