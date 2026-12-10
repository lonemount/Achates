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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Buf#<init>(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Buf#<init>(IZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Hold#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.Pt#<init>(II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Buf"

achates_tv_class_position _root_.Ir.doc "ownership.Buf"

achates_tv_word_vertex _root_.Ir.doc "ownership.Buf"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Hold"

achates_tv_class_position _root_.Ir.doc "ownership.Hold"

achates_tv_word_vertex _root_.Ir.doc "ownership.Hold"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Pt"

achates_tv_class_position _root_.Ir.doc "ownership.Pt"

achates_tv_word_vertex _root_.Ir.doc "ownership.Pt"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Buf"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Hold"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Pt"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf#<init>(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf#<init>(IZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Hold#<init>(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Buf#<init>(I)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.Buf#<init>(I)V" "ownership.Buf#<init>(IZ)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.Buf#<init>(I)V" "ownership.Buf#<init>(I)V" "ownership.Buf#<init>(IZ)V"

achates_tv_active_leaf "active:ownership.Buf#<init>(I)V:0" ["ownership.Buf#<init>(I)V", "ownership.Buf#<init>(IZ)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") "ownership.Buf#<init>(I)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") "ownership.Buf#<init>(IZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Buf#<init>(I)V") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Buf#<init>(IZ)V") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Buf#<init>(I)V" (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Buf#<init>(I)V" (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Buf#<init>(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Buf#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Buf#<init>(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.Buf#<init>(IZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") "ownership.Buf#<init>(I)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") "ownership.Buf#<init>(IZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(I)V:0") "ownership.Buf#<init>(I)V"

achates_tv_words _root_.Ir.doc "ownership.Buf#<init>(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Buf#<init>(IZ)V"

achates_tv_active_leaf "active:ownership.Buf#<init>(IZ)V:0" ["ownership.Buf#<init>(IZ)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0") "ownership.Buf#<init>(IZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Buf#<init>(IZ)V") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Buf#<init>(IZ)V" (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Buf#<init>(IZ)V" (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Buf#<init>(IZ)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Buf#<init>(IZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0") "ownership.Buf#<init>(IZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Buf#<init>(IZ)V:0") "ownership.Buf#<init>(IZ)V"

achates_tv_words _root_.Ir.doc "ownership.Buf#<init>(IZ)V"

achates_tv_activation_root _root_.Ir.doc "ownership.Hold#<init>(II)V"

achates_tv_activation_edge _root_.Ir.doc "ownership.Hold#<init>(II)V" "ownership.Pt#<init>(II)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.Hold#<init>(II)V" "ownership.Hold#<init>(II)V" "ownership.Pt#<init>(II)V"

achates_tv_active_leaf "active:ownership.Hold#<init>(II)V:0" ["ownership.Hold#<init>(II)V", "ownership.Pt#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") "ownership.Hold#<init>(II)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Hold#<init>(II)V") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pt#<init>(II)V") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Hold#<init>(II)V" (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Hold#<init>(II)V" (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Hold#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Hold#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.Hold#<init>(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") "ownership.Hold#<init>(II)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Hold#<init>(II)V:0") "ownership.Hold#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Hold#<init>(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_activation_edge _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" "ownership.Buf#<init>(IZ)V"

achates_tv_activation_reach _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" "ownership.Buf#<init>(IZ)V"

achates_tv_active_leaf "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0" ["ownership.Buf#<init>(IZ)V", "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") "ownership.Buf#<init>(IZ)V"

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Buf#<init>(IZ)V") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") "ownership.Buf#<init>(IZ)V"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;:0") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_words _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_active_leaf "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0" ["ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I" (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I" (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I:0") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_words _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"

achates_tv_activation_root _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_active_leaf "active:ownership.Pt#<init>(II)V:0" ["ownership.Pt#<init>(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.Pt#<init>(II)V") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.Pt#<init>(II)V" (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.Pt#<init>(II)V" (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.Pt#<init>(II)V:0") "ownership.Pt#<init>(II)V"

achates_tv_words _root_.Ir.doc "ownership.Pt#<init>(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Buf"

achates_tv_subclass_index _root_.Ir.doc "ownership.Buf"

achates_tv_class_node_index _root_.Ir.doc "ownership.Buf"

achates_tv_class_last _root_.Ir.doc "ownership.Buf"

achates_tv_tree_root _root_.Ir.doc "ownership.Buf"

achates_tv_class_fields _root_.Ir.doc "ownership.Buf"

achates_tv_class_names _root_.Ir.doc "ownership.Buf"

achates_tv_class_chain _root_.Ir.doc "ownership.Hold"

achates_tv_subclass_index _root_.Ir.doc "ownership.Hold"

achates_tv_class_node_index _root_.Ir.doc "ownership.Hold"

achates_tv_class_last _root_.Ir.doc "ownership.Hold"

achates_tv_tree_root _root_.Ir.doc "ownership.Hold"

achates_tv_class_fields _root_.Ir.doc "ownership.Hold"

achates_tv_class_names _root_.Ir.doc "ownership.Hold"

achates_tv_class_chain _root_.Ir.doc "ownership.Pt"

achates_tv_subclass_index _root_.Ir.doc "ownership.Pt"

achates_tv_class_node_index _root_.Ir.doc "ownership.Pt"

achates_tv_class_last _root_.Ir.doc "ownership.Pt"

achates_tv_tree_root _root_.Ir.doc "ownership.Pt"

achates_tv_class_fields _root_.Ir.doc "ownership.Pt"

achates_tv_class_names _root_.Ir.doc "ownership.Pt"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Buf"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Hold"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Pt"

achates_tv_variant_selected _root_.Ir.doc "ownership.Buf"

achates_tv_variant_selected _root_.Ir.doc "ownership.Hold"

achates_tv_variant_selected _root_.Ir.doc "ownership.Pt"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Buf"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Buf"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Pt"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Hold"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Hold"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Buf"

achates_tv_value_fields _root_.Ir.doc "ownership.Hold"

achates_tv_value_fields _root_.Ir.doc "ownership.Pt"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Hold"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.Buf#<init>(I)V" _root_.ownership.Buf.new_I_V

achates_tv_scalar_entry _root_.Ir.doc "ownership.Buf#<init>(IZ)V" _root_.ownership.Buf.new_IZ_V

achates_tv_scalar_entry _root_.Ir.doc "ownership.Hold#<init>(II)V" _root_.ownership.Hold.new

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" _root_.ownership.OwnFieldAllPathsKt.make

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I" _root_.ownership.OwnFieldAllPathsKt.total

achates_tv_scalar_entry _root_.Ir.doc "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf#<init>(IZ)V" _root_.ownership.Buf.new_IZ_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf#<init>(IZ)V" _root_.ownership.Buf.new_IZ_V _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Buf#<init>(IZ)V"
-- tv-kinds: cond.cmp,constructor,expr.binop,expr.const,expr.conv,expr.load,expr.newarray,op.iadd,op.iand,op.icmpeq,op.ofBool,place.field,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Buf.new_IZ_V.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Buf#<init>(IZ)V" _root_.ownership.Buf.new_IZ_V [] [(.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf#<init>(I)V" _root_.ownership.Buf.new_I_V _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Buf#<init>(I)V" _root_.ownership.Buf.new_I_V _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Buf#<init>(I)V"
-- tv-kinds: call.exact,cond.cmp,constructor,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.call,stmt.if,stmt.return,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Buf.new_I_V.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Buf#<init>(I)V" _root_.ownership.Buf.new_I_V [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Pt#<init>(II)V"
-- tv-kinds: constructor,expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.cls
-- tv-covered: yes
theorem ownership.Pt.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Pt#<init>(II)V" _root_.ownership.Pt.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Hold#<init>(II)V" _root_.ownership.Hold.new _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Hold#<init>(II)V" _root_.ownership.Hold.new _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.Hold#<init>(II)V"
-- tv-kinds: call.exact,constructor,expr.binop,expr.const,expr.load,expr.new,expr.newarray,op.iadd,op.iand,place.field,place.local,stmt.assign,stmt.call,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls
-- tv-covered: yes
theorem ownership.Hold.new.tv : _root_.Sem.tv _root_.Ir.doc "ownership.Hold#<init>(II)V" _root_.ownership.Hold.new [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" _root_.ownership.OwnFieldAllPathsKt.make _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" _root_.ownership.OwnFieldAllPathsKt.make _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;"
-- tv-kinds: call.exact,expr.conv,expr.load,expr.new,op.ofBool,place.local,stmt.assign,stmt.call,stmt.return,type.I,type.Z,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnFieldAllPathsKt.make.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFieldAllPathsKt#make(IZ)Lownership/Buf;" _root_.ownership.OwnFieldAllPathsKt.make [] [(.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I" _root_.ownership.OwnFieldAllPathsKt.total _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I" _root_.ownership.OwnFieldAllPathsKt.total _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,place.field,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnFieldAllPathsKt.total.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnFieldAllPathsKt#total(Lownership/Hold;)I" _root_.ownership.OwnFieldAllPathsKt.total [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
