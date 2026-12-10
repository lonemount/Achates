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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#copy([I[III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#divIdx([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#divLen(I[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#inLoop([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#lenDiv([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#neg(II)[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#neg3(III)[[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#nested([I[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#newDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#sizeThenNull([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#storeDiv([IIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Order#two([I[II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#copy([I[III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#divIdx([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#divLen(I[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#inLoop([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#lenDiv([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#neg(II)[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#neg3(III)[[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#nested([I[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#newDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#sizeThenNull([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#storeDiv([IIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#two([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#copy([I[III)I"

achates_tv_active_leaf "active:review.Order#copy([I[III)I:0" ["review.Order#copy([I[III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#copy([I[III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#copy([I[III)I:0") "review.Order#copy([I[III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#copy([I[III)I") (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#copy([I[III)I:0") (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#copy([I[III)I" (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#copy([I[III)I" (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#copy([I[III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#copy([I[III)I"

achates_tv_route_record _root_.Ir.doc "review.Order#copy([I[III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#copy([I[III)I:0") "review.Order#copy([I[III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#copy([I[III)I:0") (achates_tv_active% "active:review.Order#copy([I[III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#copy([I[III)I:0") "review.Order#copy([I[III)I"

achates_tv_words _root_.Ir.doc "review.Order#copy([I[III)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#divIdx([III)I"

achates_tv_active_leaf "active:review.Order#divIdx([III)I:0" ["review.Order#divIdx([III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#divIdx([III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#divIdx([III)I:0") "review.Order#divIdx([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#divIdx([III)I") (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divIdx([III)I:0") (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#divIdx([III)I" (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#divIdx([III)I" (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#divIdx([III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#divIdx([III)I"

achates_tv_route_record _root_.Ir.doc "review.Order#divIdx([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divIdx([III)I:0") "review.Order#divIdx([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divIdx([III)I:0") (achates_tv_active% "active:review.Order#divIdx([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divIdx([III)I:0") "review.Order#divIdx([III)I"

achates_tv_words _root_.Ir.doc "review.Order#divIdx([III)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#divLen(I[I)I"

achates_tv_active_leaf "active:review.Order#divLen(I[I)I:0" ["review.Order#divLen(I[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#divLen(I[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#divLen(I[I)I:0") "review.Order#divLen(I[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#divLen(I[I)I") (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divLen(I[I)I:0") (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#divLen(I[I)I" (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#divLen(I[I)I" (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#divLen(I[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#divLen(I[I)I"

achates_tv_route_record _root_.Ir.doc "review.Order#divLen(I[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divLen(I[I)I:0") "review.Order#divLen(I[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divLen(I[I)I:0") (achates_tv_active% "active:review.Order#divLen(I[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#divLen(I[I)I:0") "review.Order#divLen(I[I)I"

achates_tv_words _root_.Ir.doc "review.Order#divLen(I[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#inLoop([II)I"

achates_tv_active_leaf "active:review.Order#inLoop([II)I:0" ["review.Order#inLoop([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#inLoop([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#inLoop([II)I:0") "review.Order#inLoop([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#inLoop([II)I") (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#inLoop([II)I:0") (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#inLoop([II)I" (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#inLoop([II)I" (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#inLoop([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#inLoop([II)I"

achates_tv_route_record _root_.Ir.doc "review.Order#inLoop([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#inLoop([II)I:0") "review.Order#inLoop([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#inLoop([II)I:0") (achates_tv_active% "active:review.Order#inLoop([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#inLoop([II)I:0") "review.Order#inLoop([II)I"

achates_tv_words _root_.Ir.doc "review.Order#inLoop([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#lenDiv([II)I"

achates_tv_active_leaf "active:review.Order#lenDiv([II)I:0" ["review.Order#lenDiv([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#lenDiv([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#lenDiv([II)I:0") "review.Order#lenDiv([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#lenDiv([II)I") (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#lenDiv([II)I:0") (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#lenDiv([II)I" (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#lenDiv([II)I" (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#lenDiv([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#lenDiv([II)I"

achates_tv_route_record _root_.Ir.doc "review.Order#lenDiv([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#lenDiv([II)I:0") "review.Order#lenDiv([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#lenDiv([II)I:0") (achates_tv_active% "active:review.Order#lenDiv([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#lenDiv([II)I:0") "review.Order#lenDiv([II)I"

achates_tv_words _root_.Ir.doc "review.Order#lenDiv([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#neg(II)[[I"

achates_tv_active_leaf "active:review.Order#neg(II)[[I:0" ["review.Order#neg(II)[[I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#neg(II)[[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#neg(II)[[I:0") "review.Order#neg(II)[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#neg(II)[[I") (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg(II)[[I:0") (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#neg(II)[[I" (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#neg(II)[[I" (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_reads _root_.Ir.doc "review.Order#neg(II)[[I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#neg(II)[[I"

achates_tv_route_record _root_.Ir.doc "review.Order#neg(II)[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg(II)[[I:0") "review.Order#neg(II)[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg(II)[[I:0") (achates_tv_active% "active:review.Order#neg(II)[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg(II)[[I:0") "review.Order#neg(II)[[I"

achates_tv_words _root_.Ir.doc "review.Order#neg(II)[[I"

achates_tv_activation_root _root_.Ir.doc "review.Order#neg3(III)[[[I"

achates_tv_active_leaf "active:review.Order#neg3(III)[[[I:0" ["review.Order#neg3(III)[[[I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#neg3(III)[[[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#neg3(III)[[[I:0") "review.Order#neg3(III)[[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#neg3(III)[[[I") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#neg3(III)[[[I" (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#neg3(III)[[[I" (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_reads _root_.Ir.doc "review.Order#neg3(III)[[[I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#neg3(III)[[[I"

achates_tv_route_record _root_.Ir.doc "review.Order#neg3(III)[[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0") "review.Order#neg3(III)[[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#neg3(III)[[[I:0") "review.Order#neg3(III)[[[I"

achates_tv_words _root_.Ir.doc "review.Order#neg3(III)[[[I"

achates_tv_activation_root _root_.Ir.doc "review.Order#nested([I[II)I"

achates_tv_active_leaf "active:review.Order#nested([I[II)I:0" ["review.Order#nested([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#nested([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#nested([I[II)I:0") "review.Order#nested([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#nested([I[II)I") (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#nested([I[II)I:0") (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#nested([I[II)I" (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#nested([I[II)I" (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#nested([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#nested([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Order#nested([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#nested([I[II)I:0") "review.Order#nested([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#nested([I[II)I:0") (achates_tv_active% "active:review.Order#nested([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#nested([I[II)I:0") "review.Order#nested([I[II)I"

achates_tv_words _root_.Ir.doc "review.Order#nested([I[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#newDiv(II)I"

achates_tv_active_leaf "active:review.Order#newDiv(II)I:0" ["review.Order#newDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#newDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#newDiv(II)I:0") "review.Order#newDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#newDiv(II)I") (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#newDiv(II)I:0") (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#newDiv(II)I" (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#newDiv(II)I" (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#newDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#newDiv(II)I"

achates_tv_route_record _root_.Ir.doc "review.Order#newDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#newDiv(II)I:0") "review.Order#newDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#newDiv(II)I:0") (achates_tv_active% "active:review.Order#newDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#newDiv(II)I:0") "review.Order#newDiv(II)I"

achates_tv_words _root_.Ir.doc "review.Order#newDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#sizeThenNull([II)I"

achates_tv_active_leaf "active:review.Order#sizeThenNull([II)I:0" ["review.Order#sizeThenNull([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0") "review.Order#sizeThenNull([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#sizeThenNull([II)I") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#sizeThenNull([II)I" (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#sizeThenNull([II)I" (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#sizeThenNull([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#sizeThenNull([II)I"

achates_tv_route_record _root_.Ir.doc "review.Order#sizeThenNull([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0") "review.Order#sizeThenNull([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#sizeThenNull([II)I:0") "review.Order#sizeThenNull([II)I"

achates_tv_words _root_.Ir.doc "review.Order#sizeThenNull([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Order#storeDiv([IIII)V"

achates_tv_active_leaf "active:review.Order#storeDiv([IIII)V:0" ["review.Order#storeDiv([IIII)V"]

achates_tv_order_key (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0") "review.Order#storeDiv([IIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#storeDiv([IIII)V") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#storeDiv([IIII)V" (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#storeDiv([IIII)V" (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_reads _root_.Ir.doc "review.Order#storeDiv([IIII)V"

achates_tv_empty_reads _root_.Ir.doc "review.Order#storeDiv([IIII)V"

achates_tv_route_record _root_.Ir.doc "review.Order#storeDiv([IIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0") "review.Order#storeDiv([IIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#storeDiv([IIII)V:0") "review.Order#storeDiv([IIII)V"

achates_tv_words _root_.Ir.doc "review.Order#storeDiv([IIII)V"

achates_tv_activation_root _root_.Ir.doc "review.Order#two([I[II)I"

achates_tv_active_leaf "active:review.Order#two([I[II)I:0" ["review.Order#two([I[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Order#two([I[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Order#two([I[II)I:0") "review.Order#two([I[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Order#two([I[II)I") (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#two([I[II)I:0") (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Order#two([I[II)I" (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Order#two([I[II)I" (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Order#two([I[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Order#two([I[II)I"

achates_tv_route_record _root_.Ir.doc "review.Order#two([I[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#two([I[II)I:0") "review.Order#two([I[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#two([I[II)I:0") (achates_tv_active% "active:review.Order#two([I[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Order#two([I[II)I:0") "review.Order#two([I[II)I"

achates_tv_words _root_.Ir.doc "review.Order#two([I[II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Order.inLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Order.inLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Order.inLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Order#copy([I[III)I" _root_.review.Order.copy

achates_tv_scalar_entry _root_.Ir.doc "review.Order#divIdx([III)I" _root_.review.Order.divIdx

achates_tv_scalar_entry _root_.Ir.doc "review.Order#divLen(I[I)I" _root_.review.Order.divLen

achates_tv_scalar_entry _root_.Ir.doc "review.Order#inLoop([II)I" _root_.review.Order.inLoop

achates_tv_scalar_entry _root_.Ir.doc "review.Order#lenDiv([II)I" _root_.review.Order.lenDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Order#neg(II)[[I" _root_.review.Order.neg

achates_tv_scalar_entry _root_.Ir.doc "review.Order#neg3(III)[[[I" _root_.review.Order.neg3

achates_tv_scalar_entry _root_.Ir.doc "review.Order#nested([I[II)I" _root_.review.Order.nested

achates_tv_scalar_entry _root_.Ir.doc "review.Order#newDiv(II)I" _root_.review.Order.newDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Order#sizeThenNull([II)I" _root_.review.Order.sizeThenNull

achates_tv_scalar_entry _root_.Ir.doc "review.Order#storeDiv([IIII)V" _root_.review.Order.storeDiv

achates_tv_scalar_entry _root_.Ir.doc "review.Order#two([I[II)I" _root_.review.Order.two

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#copy([I[III)I" _root_.review.Order.copy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#copy([I[III)I" _root_.review.Order.copy _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#copy([I[III)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Order.copy.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#copy([I[III)I" _root_.review.Order.copy [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#divIdx([III)I" _root_.review.Order.divIdx _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#divIdx([III)I" _root_.review.Order.divIdx _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#divIdx([III)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.divIdx.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#divIdx([III)I" _root_.review.Order.divIdx [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#divLen(I[I)I" _root_.review.Order.divLen _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#divLen(I[I)I" _root_.review.Order.divLen _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#divLen(I[I)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.divLen.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#divLen(I[I)I" _root_.review.Order.divLen [] [(.nonnull 1), (.unshared 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#inLoop([II)I" _root_.review.Order.inLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#inLoop([II)I" _root_.review.Order.inLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#inLoop([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.idiv,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.inLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#inLoop([II)I" _root_.review.Order.inLoop [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#lenDiv([II)I" _root_.review.Order.lenDiv _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#lenDiv([II)I" _root_.review.Order.lenDiv _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#lenDiv([II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.lenDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#lenDiv([II)I" _root_.review.Order.lenDiv [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#neg(II)[[I" _root_.review.Order.neg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#neg(II)[[I" _root_.review.Order.neg _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#neg(II)[[I"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.neg.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#neg(II)[[I" _root_.review.Order.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#neg3(III)[[[I" _root_.review.Order.neg3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#neg3(III)[[[I" _root_.review.Order.neg3 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#neg3(III)[[[I"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.neg3.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#neg3(III)[[[I" _root_.review.Order.neg3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#nested([I[II)I" _root_.review.Order.nested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#nested([I[II)I" _root_.review.Order.nested _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#nested([I[II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.nested.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#nested([I[II)I" _root_.review.Order.nested [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#newDiv(II)I" _root_.review.Order.newDiv _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#newDiv(II)I" _root_.review.Order.newDiv _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#newDiv(II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,expr.newarray,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.newDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#newDiv(II)I" _root_.review.Order.newDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#sizeThenNull([II)I" _root_.review.Order.sizeThenNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#sizeThenNull([II)I" _root_.review.Order.sizeThenNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#sizeThenNull([II)I"
-- tv-kinds: expr.alen,expr.load,expr.newarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.sizeThenNull.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#sizeThenNull([II)I" _root_.review.Order.sizeThenNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#storeDiv([IIII)V" _root_.review.Order.storeDiv _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#storeDiv([IIII)V" _root_.review.Order.storeDiv _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#storeDiv([IIII)V"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.elem,place.local,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Order.storeDiv.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#storeDiv([IIII)V" _root_.review.Order.storeDiv [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#two([I[II)I" _root_.review.Order.two _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Order#two([I[II)I" _root_.review.Order.two _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Order#two([I[II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Order.two.tv : _root_.Sem.tv _root_.Ir.doc "review.Order#two([I[II)I" _root_.review.Order.two [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
