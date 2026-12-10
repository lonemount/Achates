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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#<init>()V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#<init>(Lspec/Box;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#add(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#add(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Box#add(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Cell#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Box"

achates_tv_class_position _root_.Ir.doc "spec.Box"

achates_tv_word_vertex _root_.Ir.doc "spec.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "spec.Cell"

achates_tv_class_position _root_.Ir.doc "spec.Cell"

achates_tv_word_vertex _root_.Ir.doc "spec.Cell"

achates_tv_word_class_closed _root_.Ir.doc "spec.Box"

achates_tv_word_class_closed _root_.Ir.doc "spec.Cell"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>()V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(Lspec/Box;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_activation_root _root_.Ir.doc "spec.Box#<init>()V"

achates_tv_active_leaf "active:spec.Box#<init>()V:0" ["spec.Box#<init>()V"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#<init>()V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#<init>()V:0") "spec.Box#<init>()V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#<init>()V") (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>()V:0") (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#<init>()V" (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#<init>()V" (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_reads _root_.Ir.doc "spec.Box#<init>()V"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#<init>()V"

achates_tv_route_record _root_.Ir.doc "spec.Box#<init>()V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>()V:0") "spec.Box#<init>()V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>()V:0") (achates_tv_active% "active:spec.Box#<init>()V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>()V:0") "spec.Box#<init>()V"

achates_tv_words _root_.Ir.doc "spec.Box#<init>()V"

achates_tv_activation_root _root_.Ir.doc "spec.Box#<init>(I)V"

achates_tv_active_leaf "active:spec.Box#<init>(I)V:0" ["spec.Box#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#<init>(I)V:0") "spec.Box#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#<init>(I)V") (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(I)V:0") (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#<init>(I)V" (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#<init>(I)V" (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "spec.Box#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "spec.Box#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(I)V:0") "spec.Box#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(I)V:0") (achates_tv_active% "active:spec.Box#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(I)V:0") "spec.Box#<init>(I)V"

achates_tv_words _root_.Ir.doc "spec.Box#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V"

achates_tv_active_leaf "active:spec.Box#<init>(Lspec/Box;)V:0" ["spec.Box#<init>(Lspec/Box;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0") "spec.Box#<init>(Lspec/Box;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V" (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V" (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_reads _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V"

achates_tv_route_record _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0") "spec.Box#<init>(Lspec/Box;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Box;)V:0") "spec.Box#<init>(Lspec/Box;)V"

achates_tv_words _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V"

achates_tv_activation_root _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_active_leaf "active:spec.Box#<init>(Lspec/Cell;)V:0" ["spec.Box#<init>(Lspec/Cell;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0") "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V" (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V" (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_reads _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_route_record _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0") "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#<init>(Lspec/Cell;)V:0") "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_words _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V"

achates_tv_activation_root _root_.Ir.doc "spec.Box#add(I)I"

achates_tv_active_leaf "active:spec.Box#add(I)I:0" ["spec.Box#add(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#add(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#add(I)I:0") "spec.Box#add(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#add(I)I") (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(I)I:0") (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#add(I)I" (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#add(I)I" (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Box#add(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#add(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Box#add(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(I)I:0") "spec.Box#add(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(I)I:0") (achates_tv_active% "active:spec.Box#add(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(I)I:0") "spec.Box#add(I)I"

achates_tv_words _root_.Ir.doc "spec.Box#add(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Box#add(J)J"

achates_tv_active_leaf "active:spec.Box#add(J)J:0" ["spec.Box#add(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#add(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#add(J)J:0") "spec.Box#add(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#add(J)J") (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(J)J:0") (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#add(J)J" (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#add(J)J" (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.Box#add(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#add(J)J"

achates_tv_route_record _root_.Ir.doc "spec.Box#add(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(J)J:0") "spec.Box#add(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(J)J:0") (achates_tv_active% "active:spec.Box#add(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(J)J:0") "spec.Box#add(J)J"

achates_tv_words _root_.Ir.doc "spec.Box#add(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.Box#add(Lspec/Cell;)I:0" ["spec.Box#add(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0") "spec.Box#add(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I" (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I" (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0") "spec.Box#add(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Box#add(Lspec/Cell;)I:0") "spec.Box#add(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.Cell#<init>(II)V"

achates_tv_active_leaf "active:spec.Cell#<init>(II)V:0" ["spec.Cell#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.Cell#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Cell#<init>(II)V:0") "spec.Cell#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#<init>(II)V") (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(II)V:0") (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.Cell#<init>(II)V" (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Cell#<init>(II)V" (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "spec.Cell#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.Cell#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "spec.Cell#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(II)V:0") "spec.Cell#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(II)V:0") (achates_tv_active% "active:spec.Cell#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Cell#<init>(II)V:0") "spec.Cell#<init>(II)V"

achates_tv_words _root_.Ir.doc "spec.Cell#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0" ["spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I", "spec.NamesOverloadClassKt#size(Lspec/Box;)I", "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I", "spec.NamesOverloadClassKt#size(Lspec/Cell;)I", "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I", "spec.NamesOverloadClassKt#touch(Lspec/Box;)V", "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 2

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 3

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 4

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 5

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 6

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 4 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 6 2

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 0 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 4 4

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") 0 8

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;" "spec.Box#<init>(I)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;" "spec.NamesOverloadClassKt#make(I)Lspec/Box;" "spec.Box#<init>(I)V"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0" ["spec.Box#<init>(I)V", "spec.NamesOverloadClassKt#make(I)Lspec/Box;"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") "spec.Box#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Box#<init>(I)V") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;" (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;" (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") "spec.Box#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(I)Lspec/Box;:0") "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_activation_edge _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" "spec.Cell#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" "spec.Cell#<init>(II)V"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0" ["spec.Cell#<init>(II)V", "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") 0

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") 1

achates_tv_order_merge (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") 0 2

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") "spec.Cell#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Cell#<init>(II)V") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_route_record _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") "spec.Cell#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#make(II)Lspec/Cell;:0") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0" ["spec.NamesOverloadClassKt#size(Lspec/Box;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0" ["spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0" ["spec.NamesOverloadClassKt#size(Lspec/Cell;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0" ["spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I:0") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0" ["spec.NamesOverloadClassKt#touch(Lspec/Box;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Box;)V:0") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"

achates_tv_activation_root _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_active_leaf "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0" ["spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_reads _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesOverloadClassKt#touch(Lspec/Cell;)V:0") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_words _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "spec.Box"

achates_tv_subclass_index _root_.Ir.doc "spec.Box"

achates_tv_class_node_index _root_.Ir.doc "spec.Box"

achates_tv_class_last _root_.Ir.doc "spec.Box"

achates_tv_tree_root _root_.Ir.doc "spec.Box"

achates_tv_class_fields _root_.Ir.doc "spec.Box"

achates_tv_class_names _root_.Ir.doc "spec.Box"

achates_tv_class_chain _root_.Ir.doc "spec.Cell"

achates_tv_subclass_index _root_.Ir.doc "spec.Cell"

achates_tv_class_node_index _root_.Ir.doc "spec.Cell"

achates_tv_class_last _root_.Ir.doc "spec.Cell"

achates_tv_tree_root _root_.Ir.doc "spec.Cell"

achates_tv_class_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_names _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Box"

achates_tv_variant_parent_index _root_.Ir.doc "spec.Cell"

achates_tv_variant_selected _root_.Ir.doc "spec.Box"

achates_tv_variant_selected _root_.Ir.doc "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "spec.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "spec.Cell"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "spec.Box"

achates_tv_value_fields _root_.Ir.doc "spec.Cell"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#<init>()V" _root_.spec.Box.new__V

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#<init>(I)V" _root_.spec.Box.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V" _root_.spec.Box.«new_Lspec/Box;_V»

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V" _root_.spec.Box.«new_Lspec/Cell;_V»

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#add(I)I" _root_.spec.Box.add_I_I

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#add(J)J" _root_.spec.Box.add_J_J

achates_tv_scalar_entry _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I" _root_.spec.Box.«add_Lspec/Cell;_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.Cell#<init>(II)V" _root_.spec.Cell.new

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.callAll

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;" _root_.spec.NamesOverloadClassKt.«make_I_Lspec/Box;»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" _root_.spec.NamesOverloadClassKt.«make_II_Lspec/Cell;»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;Lspec/Cell;_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;Lspec/Box;_I»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Box;_V»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Cell;_V»

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>()V" _root_.spec.Box.new__V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>()V" _root_.spec.Box.new__V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#<init>()V"
-- tv-kinds: constructor,stmt.return,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Box.new__V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#<init>()V" _root_.spec.Box.new__V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(I)V" _root_.spec.Box.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(I)V" _root_.spec.Box.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#<init>(I)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Box.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#<init>(I)V" _root_.spec.Box.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(Lspec/Box;)V" _root_.spec.Box.«new_Lspec/Box;_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(Lspec/Box;)V" _root_.spec.Box.«new_Lspec/Box;_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#<init>(Lspec/Box;)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Box.«new_Lspec/Box;_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#<init>(Lspec/Box;)V" _root_.spec.Box.«new_Lspec/Box;_V» [] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(Lspec/Cell;)V" _root_.spec.Box.«new_Lspec/Cell;_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#<init>(Lspec/Cell;)V" _root_.spec.Box.«new_Lspec/Cell;_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#<init>(Lspec/Cell;)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Box.«new_Lspec/Cell;_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#<init>(Lspec/Cell;)V" _root_.spec.Box.«new_Lspec/Cell;_V» [] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(I)I" _root_.spec.Box.add_I_I _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(I)I" _root_.spec.Box.add_I_I _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#add(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Box.add_I_I.tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#add(I)I" _root_.spec.Box.add_I_I [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(J)J" _root_.spec.Box.add_J_J _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(J)J" _root_.spec.Box.add_J_J _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#add(J)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,op.l2i,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Box.add_J_J.tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#add(J)J" _root_.spec.Box.add_J_J [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(Lspec/Cell;)I" _root_.spec.Box.«add_Lspec/Cell;_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Box#add(Lspec/Cell;)I" _root_.spec.Box.«add_Lspec/Cell;_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Box#add(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.Box.«add_Lspec/Cell;_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.Box#add(Lspec/Cell;)I" _root_.spec.Box.«add_Lspec/Cell;_I» [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(II)V" _root_.spec.Cell.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.Cell#<init>(II)V" _root_.spec.Cell.new _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.Cell#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem spec.Cell.new.tv : _root_.Sem.tv _root_.Ir.doc "spec.Cell#<init>(II)V" _root_.spec.Cell.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Cell;_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Cell;_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«touch_Lspec/Cell;_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Cell;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Cell;_V» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#size(Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«size_Lspec/Cell;_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#size(Lspec/Box;)I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«size_Lspec/Box;_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;_I» [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;Lspec/Cell;_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;Lspec/Cell;_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.imul,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«size_Lspec/Box;Lspec/Cell;_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Box;Lspec/Cell;_I» [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;Lspec/Box;_I» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;Lspec/Box;_I» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«size_Lspec/Cell;Lspec/Box;_I».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#size(Lspec/Cell;Lspec/Box;)I" _root_.spec.NamesOverloadClassKt.«size_Lspec/Cell;Lspec/Box;_I» [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Box;_V» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Box;_V» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#touch(Lspec/Box;)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«touch_Lspec/Box;_V».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#touch(Lspec/Box;)V" _root_.spec.NamesOverloadClassKt.«touch_Lspec/Box;_V» [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.callAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.callAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls,written-parameter
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.callAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#callAll(Lspec/Box;Lspec/Cell;)I" _root_.spec.NamesOverloadClassKt.callAll [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#make(I)Lspec/Box;" _root_.spec.NamesOverloadClassKt.«make_I_Lspec/Box;» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#make(I)Lspec/Box;" _root_.spec.NamesOverloadClassKt.«make_I_Lspec/Box;» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#make(I)Lspec/Box;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«make_I_Lspec/Box;».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#make(I)Lspec/Box;" _root_.spec.NamesOverloadClassKt.«make_I_Lspec/Box;» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" _root_.spec.NamesOverloadClassKt.«make_II_Lspec/Cell;» _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" _root_.spec.NamesOverloadClassKt.«make_II_Lspec/Cell;» _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.NamesOverloadClassKt#make(II)Lspec/Cell;"
-- tv-kinds: call.exact,expr.load,expr.new,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem spec.NamesOverloadClassKt.«make_II_Lspec/Cell;».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesOverloadClassKt#make(II)Lspec/Cell;" _root_.spec.NamesOverloadClassKt.«make_II_Lspec/Cell;» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
