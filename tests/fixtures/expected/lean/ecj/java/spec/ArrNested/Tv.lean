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

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#fillAll([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#get([[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#incrementRow([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#replaceRow([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#rowLen([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#rows([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#set([[IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#setFirst([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#sumAll([[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#fillAll([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#get([[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#incrementRow([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#replaceRow([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#rowLen([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#rows([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#set([[IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#setFirst([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#sumAll([[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#fillAll([[II)V"

achates_tv_active_leaf "active:spec.ArrNested#fillAll([[II)V:0" ["spec.ArrNested#fillAll([[II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0") "spec.ArrNested#fillAll([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#fillAll([[II)V") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#fillAll([[II)V" (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#fillAll([[II)V" (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#fillAll([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#fillAll([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#fillAll([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0") "spec.ArrNested#fillAll([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#fillAll([[II)V:0") "spec.ArrNested#fillAll([[II)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#fillAll([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#get([[III)I"

achates_tv_active_leaf "active:spec.ArrNested#get([[III)I:0" ["spec.ArrNested#get([[III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#get([[III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#get([[III)I:0") "spec.ArrNested#get([[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#get([[III)I") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#get([[III)I" (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#get([[III)I" (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#get([[III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#get([[III)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#get([[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0") "spec.ArrNested#get([[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#get([[III)I:0") "spec.ArrNested#get([[III)I"

achates_tv_words _root_.Ir.doc "spec.ArrNested#get([[III)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V"

achates_tv_active_leaf "active:spec.ArrNested#incrementRow([[II)V:0" ["spec.ArrNested#incrementRow([[II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0") "spec.ArrNested#incrementRow([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V" (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V" (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0") "spec.ArrNested#incrementRow([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#incrementRow([[II)V:0") "spec.ArrNested#incrementRow([[II)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_active_leaf "active:spec.ArrNested#moveThenWrite([[II)V:0" ["spec.ArrNested#moveThenWrite([[II)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0") "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V" (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V" (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0") "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#moveThenWrite([[II)V:0") "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V"

achates_tv_active_leaf "active:spec.ArrNested#replaceRow([[III)V:0" ["spec.ArrNested#replaceRow([[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0") "spec.ArrNested#replaceRow([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V" (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V" (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0") "spec.ArrNested#replaceRow([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#replaceRow([[III)V:0") "spec.ArrNested#replaceRow([[III)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#rowLen([[II)I"

achates_tv_active_leaf "active:spec.ArrNested#rowLen([[II)I:0" ["spec.ArrNested#rowLen([[II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0") "spec.ArrNested#rowLen([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#rowLen([[II)I") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#rowLen([[II)I" (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#rowLen([[II)I" (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#rowLen([[II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#rowLen([[II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#rowLen([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0") "spec.ArrNested#rowLen([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rowLen([[II)I:0") "spec.ArrNested#rowLen([[II)I"

achates_tv_words _root_.Ir.doc "spec.ArrNested#rowLen([[II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#rows([[I)I"

achates_tv_active_leaf "active:spec.ArrNested#rows([[I)I:0" ["spec.ArrNested#rows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0") "spec.ArrNested#rows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#rows([[I)I") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#rows([[I)I" (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#rows([[I)I" (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#rows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#rows([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#rows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0") "spec.ArrNested#rows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#rows([[I)I:0") "spec.ArrNested#rows([[I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNested#rows([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#set([[IIII)V"

achates_tv_active_leaf "active:spec.ArrNested#set([[IIII)V:0" ["spec.ArrNested#set([[IIII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0") "spec.ArrNested#set([[IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#set([[IIII)V") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#set([[IIII)V" (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#set([[IIII)V" (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#set([[IIII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#set([[IIII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#set([[IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0") "spec.ArrNested#set([[IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#set([[IIII)V:0") "spec.ArrNested#set([[IIII)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#set([[IIII)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#setFirst([[III)V"

achates_tv_active_leaf "active:spec.ArrNested#setFirst([[III)V:0" ["spec.ArrNested#setFirst([[III)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0") "spec.ArrNested#setFirst([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#setFirst([[III)V") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#setFirst([[III)V" (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#setFirst([[III)V" (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#setFirst([[III)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#setFirst([[III)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#setFirst([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0") "spec.ArrNested#setFirst([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#setFirst([[III)V:0") "spec.ArrNested#setFirst([[III)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#setFirst([[III)V"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#sumAll([[I)I"

achates_tv_active_leaf "active:spec.ArrNested#sumAll([[I)I:0" ["spec.ArrNested#sumAll([[I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0") "spec.ArrNested#sumAll([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#sumAll([[I)I") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#sumAll([[I)I" (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#sumAll([[I)I" (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#sumAll([[I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#sumAll([[I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#sumAll([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0") "spec.ArrNested#sumAll([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#sumAll([[I)I:0") "spec.ArrNested#sumAll([[I)I"

achates_tv_words _root_.Ir.doc "spec.ArrNested#sumAll([[I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_active_leaf "active:spec.ArrNested#swapCells([[IIIII)V:0" ["spec.ArrNested#swapCells([[IIIII)V"]

achates_tv_order_key (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0") "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V" (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V" (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_reads _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_empty_reads _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_route_record _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0") "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArrNested#swapCells([[IIIII)V:0") "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_words _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.fillAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrNested.fillAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.fillAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.fillAll.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrNested.fillAll.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.fillAll.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.incrementRow.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrNested.incrementRow.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.incrementRow.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.sumAll.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrNested.sumAll.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.sumAll.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.sumAll.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ArrNested.sumAll.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ArrNested.sumAll.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#fillAll([[II)V" _root_.spec.ArrNested.fillAll

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#get([[III)I" _root_.spec.ArrNested.get

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V" _root_.spec.ArrNested.incrementRow

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V" _root_.spec.ArrNested.moveThenWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V" _root_.spec.ArrNested.replaceRow

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#rowLen([[II)I" _root_.spec.ArrNested.rowLen

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#rows([[I)I" _root_.spec.ArrNested.rows

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#set([[IIII)V" _root_.spec.ArrNested.set

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#setFirst([[III)V" _root_.spec.ArrNested.setFirst

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#sumAll([[I)I" _root_.spec.ArrNested.sumAll

achates_tv_scalar_entry _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V" _root_.spec.ArrNested.swapCells

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#fillAll([[II)V" _root_.spec.ArrNested.fillAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#fillAll([[II)V" _root_.spec.ArrNested.fillAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#fillAll([[II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.fillAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#fillAll([[II)V" _root_.spec.ArrNested.fillAll [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#get([[III)I" _root_.spec.ArrNested.get _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#get([[III)I" _root_.spec.ArrNested.get _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#get([[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNested.get.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#get([[III)I" _root_.spec.ArrNested.get [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#incrementRow([[II)V" _root_.spec.ArrNested.incrementRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#incrementRow([[II)V" _root_.spec.ArrNested.incrementRow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#incrementRow([[II)V"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.incrementRow.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#incrementRow([[II)V" _root_.spec.ArrNested.incrementRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#moveThenWrite([[II)V" _root_.spec.ArrNested.moveThenWrite _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#moveThenWrite([[II)V" _root_.spec.ArrNested.moveThenWrite _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#moveThenWrite([[II)V"
-- tv-kinds: expr.const,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.moveThenWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#moveThenWrite([[II)V" _root_.spec.ArrNested.moveThenWrite [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#replaceRow([[III)V" _root_.spec.ArrNested.replaceRow _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#replaceRow([[III)V" _root_.spec.ArrNested.replaceRow _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#replaceRow([[III)V"
-- tv-kinds: expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.replaceRow.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#replaceRow([[III)V" _root_.spec.ArrNested.replaceRow [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#rowLen([[II)I" _root_.spec.ArrNested.rowLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#rowLen([[II)I" _root_.spec.ArrNested.rowLen _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#rowLen([[II)I"
-- tv-kinds: expr.alen,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNested.rowLen.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#rowLen([[II)I" _root_.spec.ArrNested.rowLen [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#rows([[I)I" _root_.spec.ArrNested.rows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#rows([[I)I" _root_.spec.ArrNested.rows _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#rows([[I)I"
-- tv-kinds: expr.alen,place.local,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNested.rows.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#rows([[I)I" _root_.spec.ArrNested.rows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#set([[IIII)V" _root_.spec.ArrNested.set _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#set([[IIII)V" _root_.spec.ArrNested.set _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#set([[IIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.set.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#set([[IIII)V" _root_.spec.ArrNested.set [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#setFirst([[III)V" _root_.spec.ArrNested.setFirst _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#setFirst([[III)V" _root_.spec.ArrNested.setFirst _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#setFirst([[III)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.setFirst.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#setFirst([[III)V" _root_.spec.ArrNested.setFirst [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#sumAll([[I)I" _root_.spec.ArrNested.sumAll _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#sumAll([[I)I" _root_.spec.ArrNested.sumAll _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#sumAll([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.ArrNested.sumAll.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#sumAll([[I)I" _root_.spec.ArrNested.sumAll [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#swapCells([[IIIII)V" _root_.spec.ArrNested.swapCells _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArrNested#swapCells([[IIIII)V" _root_.spec.ArrNested.swapCells _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.ArrNested#swapCells([[IIIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem spec.ArrNested.swapCells.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArrNested#swapCells([[IIIII)V" _root_.spec.ArrNested.swapCells [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
