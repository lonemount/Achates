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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Counter#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Counter#bump(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Counter#first()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Span#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Span#getHi()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Span#getLo()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Span#length()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Counter"

achates_tv_class_position _root_.Ir.doc "ownership.Counter"

achates_tv_word_vertex _root_.Ir.doc "ownership.Counter"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Span"

achates_tv_class_position _root_.Ir.doc "ownership.Span"

achates_tv_word_vertex _root_.Ir.doc "ownership.Span"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Counter"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Span"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#bump(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#first()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#getHi()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#getLo()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#length()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_activation_root _root_.Ir.doc "ownership.Counter#<init>(I)V"

achates_tv_active_leaf "active:ownership.Counter#<init>(I)V:0" ["ownership.Counter#<init>(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Counter#<init>(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Counter#<init>(I)V:0") "ownership.Counter#<init>(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Counter#<init>(I)V") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Counter#<init>(I)V" (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Counter#<init>(I)V" (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Counter#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Counter#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Counter#<init>(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0") "ownership.Counter#<init>(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#<init>(I)V:0") "ownership.Counter#<init>(I)V"

achates_tv_words _root_.Ir.doc "ownership.Counter#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Counter#bump(I)V"

achates_tv_active_leaf "active:ownership.Counter#bump(I)V:0" ["ownership.Counter#bump(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Counter#bump(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Counter#bump(I)V:0") "ownership.Counter#bump(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Counter#bump(I)V") (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#bump(I)V:0") (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Counter#bump(I)V" (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Counter#bump(I)V" (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Counter#bump(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Counter#bump(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Counter#bump(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#bump(I)V:0") "ownership.Counter#bump(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#bump(I)V:0") (achates_tv_active% "active:ownership.Counter#bump(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#bump(I)V:0") "ownership.Counter#bump(I)V"

achates_tv_words _root_.Ir.doc "ownership.Counter#bump(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Counter#first()I"

achates_tv_active_leaf "active:ownership.Counter#first()I:0" ["ownership.Counter#first()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Counter#first()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Counter#first()I:0") "ownership.Counter#first()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Counter#first()I") (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#first()I:0") (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Counter#first()I" (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Counter#first()I" (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Counter#first()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Counter#first()I"

achates_tv_route_record _root_.Ir.doc "ownership.Counter#first()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#first()I:0") "ownership.Counter#first()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#first()I:0") (achates_tv_active% "active:ownership.Counter#first()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Counter#first()I:0") "ownership.Counter#first()I"

achates_tv_words _root_.Ir.doc "ownership.Counter#first()I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" "ownership.Span#getHi()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" "ownership.Span#getHi()I"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" "ownership.Span#getLo()I"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" "ownership.Span#getLo()I"

achates_tv_active_leaf "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0" ["ownership.OwnKtValFieldsKt#width(Lownership/Span;)I", "ownership.Span#getHi()I", "ownership.Span#getLo()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") 1

achates_tv_order_key (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") 0 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") 2 2

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") 0 4

achates_tv_order (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.Span#getHi()I"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.Span#getLo()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#getHi()I") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#getLo()I") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_route_record _root_.Ir.doc "ownership.Span#getHi()I"

achates_tv_route_record _root_.Ir.doc "ownership.Span#getLo()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.Span#getHi()I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.Span#getLo()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnKtValFieldsKt#width(Lownership/Span;)I:0") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Span#<init>(II)V"

achates_tv_active_leaf "active:ownership.Span#<init>(II)V:0" ["ownership.Span#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Span#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Span#<init>(II)V:0") "ownership.Span#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#<init>(II)V") (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#<init>(II)V:0") (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Span#<init>(II)V" (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Span#<init>(II)V" (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Span#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Span#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.Span#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#<init>(II)V:0") "ownership.Span#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#<init>(II)V:0") (achates_tv_active% "active:ownership.Span#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#<init>(II)V:0") "ownership.Span#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Span#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Span#getHi()I"

achates_tv_active_leaf "active:ownership.Span#getHi()I:0" ["ownership.Span#getHi()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Span#getHi()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Span#getHi()I:0") "ownership.Span#getHi()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#getHi()I") (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getHi()I:0") (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Span#getHi()I" (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Span#getHi()I" (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Span#getHi()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Span#getHi()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getHi()I:0") "ownership.Span#getHi()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getHi()I:0") (achates_tv_active% "active:ownership.Span#getHi()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getHi()I:0") "ownership.Span#getHi()I"

achates_tv_words _root_.Ir.doc "ownership.Span#getHi()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Span#getLo()I"

achates_tv_active_leaf "active:ownership.Span#getLo()I:0" ["ownership.Span#getLo()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Span#getLo()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Span#getLo()I:0") "ownership.Span#getLo()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#getLo()I") (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getLo()I:0") (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Span#getLo()I" (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Span#getLo()I" (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Span#getLo()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Span#getLo()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getLo()I:0") "ownership.Span#getLo()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getLo()I:0") (achates_tv_active% "active:ownership.Span#getLo()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#getLo()I:0") "ownership.Span#getLo()I"

achates_tv_words _root_.Ir.doc "ownership.Span#getLo()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Span#length()I"

achates_tv_active_leaf "active:ownership.Span#length()I:0" ["ownership.Span#length()I"]

achates_tv_order_key (achates_tv_active% "active:ownership.Span#length()I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Span#length()I:0") "ownership.Span#length()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#length()I") (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#length()I:0") (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Span#length()I" (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Span#length()I" (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_reads _root_.Ir.doc "ownership.Span#length()I"

achates_tv_empty_reads _root_.Ir.doc "ownership.Span#length()I"

achates_tv_route_record _root_.Ir.doc "ownership.Span#length()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#length()I:0") "ownership.Span#length()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#length()I:0") (achates_tv_active% "active:ownership.Span#length()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#length()I:0") "ownership.Span#length()I"

achates_tv_words _root_.Ir.doc "ownership.Span#length()I"

achates_tv_activation_root _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_activation_edge _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;" "ownership.Span#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;" "ownership.Span#shifted(I)Lownership/Span;" "ownership.Span#<init>(II)V"

achates_tv_active_leaf "active:ownership.Span#shifted(I)Lownership/Span;:0" ["ownership.Span#<init>(II)V", "ownership.Span#shifted(I)Lownership/Span;"]

achates_tv_order_key (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") "ownership.Span#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#<init>(II)V") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;" (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;" (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_reads _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_empty_reads _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_route_record _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") "ownership.Span#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Span#shifted(I)Lownership/Span;:0") "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_words _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Counter"

achates_tv_subclass_index _root_.Ir.doc "ownership.Counter"

achates_tv_class_node_index _root_.Ir.doc "ownership.Counter"

achates_tv_class_last _root_.Ir.doc "ownership.Counter"

achates_tv_tree_root _root_.Ir.doc "ownership.Counter"

achates_tv_class_fields _root_.Ir.doc "ownership.Counter"

achates_tv_class_names _root_.Ir.doc "ownership.Counter"

achates_tv_class_chain _root_.Ir.doc "ownership.Span"

achates_tv_subclass_index _root_.Ir.doc "ownership.Span"

achates_tv_class_node_index _root_.Ir.doc "ownership.Span"

achates_tv_class_last _root_.Ir.doc "ownership.Span"

achates_tv_tree_root _root_.Ir.doc "ownership.Span"

achates_tv_class_fields _root_.Ir.doc "ownership.Span"

achates_tv_class_names _root_.Ir.doc "ownership.Span"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Counter"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Span"

achates_tv_variant_selected _root_.Ir.doc "ownership.Counter"

achates_tv_variant_selected _root_.Ir.doc "ownership.Span"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Counter"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Span"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Span"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Counter"

achates_tv_value_fields _root_.Ir.doc "ownership.Span"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Counter#<init>(I)V" _root_.ownership.Counter.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Counter#bump(I)V" _root_.ownership.Counter.bump

achates_tv_scalar_entry _root_.Ir.doc "ownership.Counter#first()I" _root_.ownership.Counter.first

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" _root_.ownership.OwnKtValFieldsKt.width

achates_tv_scalar_entry _root_.Ir.doc "ownership.Span#<init>(II)V" _root_.ownership.Span.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.Span#getHi()I" _root_.ownership.Span.getHi

achates_tv_scalar_entry _root_.Ir.doc "ownership.Span#getLo()I" _root_.ownership.Span.getLo

achates_tv_scalar_entry _root_.Ir.doc "ownership.Span#length()I" _root_.ownership.Span.length

achates_tv_scalar_entry _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;" _root_.ownership.Span.shifted

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#<init>(I)V" _root_.ownership.Counter.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#<init>(I)V" _root_.ownership.Counter.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Counter#<init>(I)V"
-- tv-kinds: constructor,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Counter.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Counter#<init>(I)V" _root_.ownership.Counter.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#bump(I)V" _root_.ownership.Counter.bump _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#bump(I)V" _root_.ownership.Counter.bump _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Counter#bump(I)V"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.Counter.bump.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Counter#bump(I)V" _root_.ownership.Counter.bump [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#first()I" _root_.ownership.Counter.first _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Counter#first()I" _root_.ownership.Counter.first _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Counter#first()I"
-- tv-kinds: expr.const,expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Counter.first.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Counter#first()I" _root_.ownership.Counter.first [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#getLo()I" _root_.ownership.Span.getLo _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#getLo()I" _root_.ownership.Span.getLo _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Span#getLo()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Span.getLo.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Span#getLo()I" _root_.ownership.Span.getLo [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#getHi()I" _root_.ownership.Span.getHi _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#getHi()I" _root_.ownership.Span.getHi _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Span#getHi()I"
-- tv-kinds: expr.load,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Span.getHi.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Span#getHi()I" _root_.ownership.Span.getHi [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" _root_.ownership.OwnKtValFieldsKt.width _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" _root_.ownership.OwnKtValFieldsKt.width _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I"
-- tv-kinds: call.exact,expr.binop,expr.load,op.isub,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.OwnKtValFieldsKt.width.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnKtValFieldsKt#width(Lownership/Span;)I" _root_.ownership.OwnKtValFieldsKt.width [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#<init>(II)V" _root_.ownership.Span.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#<init>(II)V" _root_.ownership.Span.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Span#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Span.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Span#<init>(II)V" _root_.ownership.Span.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#length()I" _root_.ownership.Span.length _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#length()I" _root_.ownership.Span.length _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Span#length()I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Span.length.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Span#length()I" _root_.ownership.Span.length [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#shifted(I)Lownership/Span;" _root_.ownership.Span.shifted _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Span#shifted(I)Lownership/Span;" _root_.ownership.Span.shifted _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Span#shifted(I)Lownership/Span;"
-- tv-kinds: call.exact,expr.binop,expr.load,expr.new,op.iadd,place.field,place.local,stmt.assign,stmt.call,stmt.check.nonnull,stmt.return,type.I,type.cls
-- tv-covered: yes
theorem ownership.Span.shifted.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Span#shifted(I)Lownership/Span;" _root_.ownership.Span.shifted [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
