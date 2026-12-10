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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#chain([J[JIIJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#chainMixed([I[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#drop([II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#elemAssign([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#indexAssign([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#indexInc([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#lenAssign([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#lenLen([I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#lenOfNew(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#postIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#readStoreRead([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#storeAssign([I[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Fresh#twoParams([I[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chain([J[JIIJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chainMixed([I[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#drop([II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#elemAssign([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#indexAssign([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#indexInc([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenAssign([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenLen([I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenOfNew(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#postIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#readStoreRead([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#storeAssign([I[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#twoParams([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J"

achates_tv_active_leaf "active:review.Fresh#chain([J[JIIJ)J:0" ["review.Fresh#chain([J[JIIJ)J"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0") "review.Fresh#chain([J[JIIJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J" (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J" (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J"

achates_tv_route_record _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0") "review.Fresh#chain([J[JIIJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chain([J[JIIJ)J:0") "review.Fresh#chain([J[JIIJ)J"

achates_tv_words _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#chainMixed([I[III)I"

achates_tv_active_leaf "active:review.Fresh#chainMixed([I[III)I:0" ["review.Fresh#chainMixed([I[III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0") "review.Fresh#chainMixed([I[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#chainMixed([I[III)I") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#chainMixed([I[III)I" (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#chainMixed([I[III)I" (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#chainMixed([I[III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#chainMixed([I[III)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#chainMixed([I[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0") "review.Fresh#chainMixed([I[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#chainMixed([I[III)I:0") "review.Fresh#chainMixed([I[III)I"

achates_tv_words _root_.Ir.doc "review.Fresh#chainMixed([I[III)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#drop([II)V"

achates_tv_active_leaf "active:review.Fresh#drop([II)V:0" ["review.Fresh#drop([II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#drop([II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#drop([II)V:0") "review.Fresh#drop([II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#drop([II)V") (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#drop([II)V:0") (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#drop([II)V" (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#drop([II)V" (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#drop([II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#drop([II)V"

achates_tv_route_record _root_.Ir.doc "review.Fresh#drop([II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#drop([II)V:0") "review.Fresh#drop([II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#drop([II)V:0") (achates_tv_active% "active:review.Fresh#drop([II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#drop([II)V:0") "review.Fresh#drop([II)V"

achates_tv_words _root_.Ir.doc "review.Fresh#drop([II)V"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#elemAssign([I[II)I"

achates_tv_active_leaf "active:review.Fresh#elemAssign([I[II)I:0" ["review.Fresh#elemAssign([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0") "review.Fresh#elemAssign([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#elemAssign([I[II)I") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#elemAssign([I[II)I" (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#elemAssign([I[II)I" (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#elemAssign([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#elemAssign([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#elemAssign([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0") "review.Fresh#elemAssign([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#elemAssign([I[II)I:0") "review.Fresh#elemAssign([I[II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#elemAssign([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#indexAssign([II)I"

achates_tv_active_leaf "active:review.Fresh#indexAssign([II)I:0" ["review.Fresh#indexAssign([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0") "review.Fresh#indexAssign([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#indexAssign([II)I") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#indexAssign([II)I" (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#indexAssign([II)I" (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#indexAssign([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#indexAssign([II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#indexAssign([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0") "review.Fresh#indexAssign([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexAssign([II)I:0") "review.Fresh#indexAssign([II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#indexAssign([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#indexInc([II)I"

achates_tv_active_leaf "active:review.Fresh#indexInc([II)I:0" ["review.Fresh#indexInc([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#indexInc([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#indexInc([II)I:0") "review.Fresh#indexInc([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#indexInc([II)I") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#indexInc([II)I" (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#indexInc([II)I" (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#indexInc([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#indexInc([II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#indexInc([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0") "review.Fresh#indexInc([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#indexInc([II)I:0") "review.Fresh#indexInc([II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#indexInc([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#lenAssign([I[I)I"

achates_tv_active_leaf "active:review.Fresh#lenAssign([I[I)I:0" ["review.Fresh#lenAssign([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0") "review.Fresh#lenAssign([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#lenAssign([I[I)I") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#lenAssign([I[I)I" (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#lenAssign([I[I)I" (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#lenAssign([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#lenAssign([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#lenAssign([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0") "review.Fresh#lenAssign([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenAssign([I[I)I:0") "review.Fresh#lenAssign([I[I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#lenAssign([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#lenLen([I[I)I"

achates_tv_active_leaf "active:review.Fresh#lenLen([I[I)I:0" ["review.Fresh#lenLen([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0") "review.Fresh#lenLen([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#lenLen([I[I)I") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#lenLen([I[I)I" (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#lenLen([I[I)I" (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#lenLen([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#lenLen([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#lenLen([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0") "review.Fresh#lenLen([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenLen([I[I)I:0") "review.Fresh#lenLen([I[I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#lenLen([I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#lenOfNew(I)I"

achates_tv_active_leaf "active:review.Fresh#lenOfNew(I)I:0" ["review.Fresh#lenOfNew(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0") "review.Fresh#lenOfNew(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#lenOfNew(I)I") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#lenOfNew(I)I" (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#lenOfNew(I)I" (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#lenOfNew(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#lenOfNew(I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#lenOfNew(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0") "review.Fresh#lenOfNew(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#lenOfNew(I)I:0") "review.Fresh#lenOfNew(I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#lenOfNew(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#postIndex([II)I"

achates_tv_active_leaf "active:review.Fresh#postIndex([II)I:0" ["review.Fresh#postIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#postIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#postIndex([II)I:0") "review.Fresh#postIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#postIndex([II)I") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#postIndex([II)I" (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#postIndex([II)I" (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#postIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#postIndex([II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#postIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0") "review.Fresh#postIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#postIndex([II)I:0") "review.Fresh#postIndex([II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#postIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#readStoreRead([II)I"

achates_tv_active_leaf "active:review.Fresh#readStoreRead([II)I:0" ["review.Fresh#readStoreRead([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0") "review.Fresh#readStoreRead([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#readStoreRead([II)I") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#readStoreRead([II)I" (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#readStoreRead([II)I" (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#readStoreRead([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#readStoreRead([II)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#readStoreRead([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0") "review.Fresh#readStoreRead([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#readStoreRead([II)I:0") "review.Fresh#readStoreRead([II)I"

achates_tv_words _root_.Ir.doc "review.Fresh#readStoreRead([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#storeAssign([I[III)I"

achates_tv_active_leaf "active:review.Fresh#storeAssign([I[III)I:0" ["review.Fresh#storeAssign([I[III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0") "review.Fresh#storeAssign([I[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#storeAssign([I[III)I") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#storeAssign([I[III)I" (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#storeAssign([I[III)I" (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#storeAssign([I[III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#storeAssign([I[III)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#storeAssign([I[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0") "review.Fresh#storeAssign([I[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#storeAssign([I[III)I:0") "review.Fresh#storeAssign([I[III)I"

achates_tv_words _root_.Ir.doc "review.Fresh#storeAssign([I[III)I"

achates_tv_activation_root _root_.Ir.doc "review.Fresh#twoParams([I[I)I"

achates_tv_active_leaf "active:review.Fresh#twoParams([I[I)I:0" ["review.Fresh#twoParams([I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0") "review.Fresh#twoParams([I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Fresh#twoParams([I[I)I") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Fresh#twoParams([I[I)I" (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Fresh#twoParams([I[I)I" (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Fresh#twoParams([I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Fresh#twoParams([I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Fresh#twoParams([I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0") "review.Fresh#twoParams([I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Fresh#twoParams([I[I)I:0") "review.Fresh#twoParams([I[I)I"

achates_tv_words _root_.Ir.doc "review.Fresh#twoParams([I[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J" _root_.review.Fresh.chain

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#chainMixed([I[III)I" _root_.review.Fresh.chainMixed

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#drop([II)V" _root_.review.Fresh.drop

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#elemAssign([I[II)I" _root_.review.Fresh.elemAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#indexAssign([II)I" _root_.review.Fresh.indexAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#indexInc([II)I" _root_.review.Fresh.indexInc

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#lenAssign([I[I)I" _root_.review.Fresh.lenAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#lenLen([I[I)I" _root_.review.Fresh.lenLen

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#lenOfNew(I)I" _root_.review.Fresh.lenOfNew

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#postIndex([II)I" _root_.review.Fresh.postIndex

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#readStoreRead([II)I" _root_.review.Fresh.readStoreRead

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#storeAssign([I[III)I" _root_.review.Fresh.storeAssign

achates_tv_scalar_entry _root_.Ir.doc "review.Fresh#twoParams([I[I)I" _root_.review.Fresh.twoParams

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chain([J[JIIJ)J" _root_.review.Fresh.chain _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chain([J[JIIJ)J" _root_.review.Fresh.chain _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#chain([J[JIIJ)J"
-- tv-kinds: expr.load,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.J,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.chain.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#chain([J[JIIJ)J" _root_.review.Fresh.chain [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chainMixed([I[III)I" _root_.review.Fresh.chainMixed _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#chainMixed([I[III)I" _root_.review.Fresh.chainMixed _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#chainMixed([I[III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.chainMixed.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#chainMixed([I[III)I" _root_.review.Fresh.chainMixed [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#drop([II)V" _root_.review.Fresh.drop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#drop([II)V" _root_.review.Fresh.drop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#drop([II)V"
-- tv-kinds: expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.V,type.arr
-- tv-covered: yes
theorem review.Fresh.drop.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#drop([II)V" _root_.review.Fresh.drop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#elemAssign([I[II)I" _root_.review.Fresh.elemAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#elemAssign([I[II)I" _root_.review.Fresh.elemAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#elemAssign([I[II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Fresh.elemAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#elemAssign([I[II)I" _root_.review.Fresh.elemAssign [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#indexAssign([II)I" _root_.review.Fresh.indexAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#indexAssign([II)I" _root_.review.Fresh.indexAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#indexAssign([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.indexAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#indexAssign([II)I" _root_.review.Fresh.indexAssign [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#indexInc([II)I" _root_.review.Fresh.indexInc _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#indexInc([II)I" _root_.review.Fresh.indexInc _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#indexInc([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.indexInc.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#indexInc([II)I" _root_.review.Fresh.indexInc [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenAssign([I[I)I" _root_.review.Fresh.lenAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenAssign([I[I)I" _root_.review.Fresh.lenAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#lenAssign([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Fresh.lenAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#lenAssign([I[I)I" _root_.review.Fresh.lenAssign [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenLen([I[I)I" _root_.review.Fresh.lenLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenLen([I[I)I" _root_.review.Fresh.lenLen _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#lenLen([I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Fresh.lenLen.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#lenLen([I[I)I" _root_.review.Fresh.lenLen [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenOfNew(I)I" _root_.review.Fresh.lenOfNew _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#lenOfNew(I)I" _root_.review.Fresh.lenOfNew _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#lenOfNew(I)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Fresh.lenOfNew.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#lenOfNew(I)I" _root_.review.Fresh.lenOfNew [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#postIndex([II)I" _root_.review.Fresh.postIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#postIndex([II)I" _root_.review.Fresh.postIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#postIndex([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Fresh.postIndex.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#postIndex([II)I" _root_.review.Fresh.postIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#readStoreRead([II)I" _root_.review.Fresh.readStoreRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#readStoreRead([II)I" _root_.review.Fresh.readStoreRead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#readStoreRead([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.readStoreRead.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#readStoreRead([II)I" _root_.review.Fresh.readStoreRead [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#storeAssign([I[III)I" _root_.review.Fresh.storeAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#storeAssign([I[III)I" _root_.review.Fresh.storeAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#storeAssign([I[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.storeAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#storeAssign([I[III)I" _root_.review.Fresh.storeAssign [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#twoParams([I[I)I" _root_.review.Fresh.twoParams _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Fresh#twoParams([I[I)I" _root_.review.Fresh.twoParams _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Fresh#twoParams([I[I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Fresh.twoParams.tv : _root_.Sem.tv _root_.Ir.doc "review.Fresh#twoParams([I[I)I" _root_.review.Fresh.twoParams [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
