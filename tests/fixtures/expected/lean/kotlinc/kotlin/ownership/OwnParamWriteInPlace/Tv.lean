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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_slice (achates_tv_ir% _root_.Ir.doc "classes") 0

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Box"

achates_tv_class_position _root_.Ir.doc "ownership.Box"

achates_tv_word_vertex _root_.Ir.doc "ownership.Box"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.Cell"

achates_tv_class_position _root_.Ir.doc "ownership.Cell"

achates_tv_word_vertex _root_.Ir.doc "ownership.Cell"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "ownership.OwnParamWriteInPlace"

achates_tv_class_position _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_word_vertex _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Box"

achates_tv_word_class_closed _root_.Ir.doc "ownership.Cell"

achates_tv_word_class_closed _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlace#get(I)I:0" ["ownership.OwnParamWriteInPlace#get(I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0") "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0") "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#get(I)I:0") "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlace#setW(II)V:0" ["ownership.OwnParamWriteInPlace#setW(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0") "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0") "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setW(II)V:0") "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlace#setX(I)V:0" ["ownership.OwnParamWriteInPlace#setX(I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0") "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0") "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#setX(I)V:0") "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlace#tab(II)V:0" ["ownership.OwnParamWriteInPlace#tab(II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0") "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0") "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlace#tab(II)V:0") "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0" ["ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V:0") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0" ["ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V:0") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_active_leaf "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0" ["ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V" (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V:0") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_words _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "classes") "java.lang.Object"

achates_tv_class_position _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "java.lang.Object"

achates_tv_subclass_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_node_index _root_.Ir.doc "java.lang.Object"

achates_tv_class_last _root_.Ir.doc "java.lang.Object"

achates_tv_tree_root _root_.Ir.doc "java.lang.Object"

achates_tv_class_fields _root_.Ir.doc "java.lang.Object"

achates_tv_class_names _root_.Ir.doc "java.lang.Object"

achates_tv_class_chain _root_.Ir.doc "ownership.Box"

achates_tv_subclass_index _root_.Ir.doc "ownership.Box"

achates_tv_class_node_index _root_.Ir.doc "ownership.Box"

achates_tv_class_last _root_.Ir.doc "ownership.Box"

achates_tv_tree_root _root_.Ir.doc "ownership.Box"

achates_tv_class_fields _root_.Ir.doc "ownership.Box"

achates_tv_class_names _root_.Ir.doc "ownership.Box"

achates_tv_class_chain _root_.Ir.doc "ownership.Cell"

achates_tv_subclass_index _root_.Ir.doc "ownership.Cell"

achates_tv_class_node_index _root_.Ir.doc "ownership.Cell"

achates_tv_class_last _root_.Ir.doc "ownership.Cell"

achates_tv_tree_root _root_.Ir.doc "ownership.Cell"

achates_tv_class_fields _root_.Ir.doc "ownership.Cell"

achates_tv_class_names _root_.Ir.doc "ownership.Cell"

achates_tv_class_chain _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_subclass_index _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_class_node_index _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_class_last _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_tree_root _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_class_fields _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_class_names _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_variant_parent_index _root_.Ir.doc "java.lang.Object"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Box"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.Cell"

achates_tv_variant_parent_index _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_variant_selected _root_.Ir.doc "ownership.Box"

achates_tv_variant_selected _root_.Ir.doc "ownership.Cell"

achates_tv_variant_selected _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_segment_slice (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segment (achates_tv_ir% _root_.Ir.doc "doc") 0

achates_tv_class_segments (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Box"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.Cell"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.OwnParamWriteInPlace"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") true "ownership.OwnParamWriteInPlace"

achates_tv_class_type_plain (achates_tv_ir% _root_.Ir.doc "doc") false "ownership.Cell"

achates_tv_field_target (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "java.lang.Object"

achates_tv_value_fields _root_.Ir.doc "ownership.Box"

achates_tv_value_fields _root_.Ir.doc "ownership.Cell"

achates_tv_value_fields _root_.Ir.doc "ownership.OwnParamWriteInPlace"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Box"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.Cell"

achates_tv_decoder_childless (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I" _root_.ownership.OwnParamWriteInPlace.get

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V" _root_.ownership.OwnParamWriteInPlace.setW

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V" _root_.ownership.OwnParamWriteInPlace.setX

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V" _root_.ownership.OwnParamWriteInPlace.tab

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V" _root_.ownership.OwnParamWriteInPlaceKt.crossWrite

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.nested

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.tabNested

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#get(I)I" _root_.ownership.OwnParamWriteInPlace.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#get(I)I" _root_.ownership.OwnParamWriteInPlace.get _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlace#get(I)I"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr,type.cls
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlace.get.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlace#get(I)I" _root_.ownership.OwnParamWriteInPlace.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#setW(II)V" _root_.ownership.OwnParamWriteInPlace.setW _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#setW(II)V" _root_.ownership.OwnParamWriteInPlace.setW _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlace#setW(II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlace.setW.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlace#setW(II)V" _root_.ownership.OwnParamWriteInPlace.setW [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#setX(I)V" _root_.ownership.OwnParamWriteInPlace.setX _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#setX(I)V" _root_.ownership.OwnParamWriteInPlace.setX _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlace#setX(I)V"
-- tv-kinds: expr.load,place.field,place.local,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlace.setX.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlace#setX(I)V" _root_.ownership.OwnParamWriteInPlace.setX [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#tab(II)V" _root_.ownership.OwnParamWriteInPlace.tab _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlace#tab(II)V" _root_.ownership.OwnParamWriteInPlace.tab _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlace#tab(II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlace.tab.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlace#tab(II)V" _root_.ownership.OwnParamWriteInPlace.tab [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V" _root_.ownership.OwnParamWriteInPlaceKt.crossWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V" _root_.ownership.OwnParamWriteInPlaceKt.crossWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlaceKt.crossWrite.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#crossWrite(Lownership/Box;Lownership/Box;I)V" _root_.ownership.OwnParamWriteInPlaceKt.crossWrite [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.nested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.nested _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlaceKt.nested.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#nested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.nested [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.tabNested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.tabNested _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V"
-- tv-kinds: expr.load,place.elem,place.field,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,type.cls,written-parameter
-- tv-covered: yes
theorem ownership.OwnParamWriteInPlaceKt.tabNested.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamWriteInPlaceKt#tabNested(Lownership/Cell;II)V" _root_.ownership.OwnParamWriteInPlaceKt.tabNested [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
