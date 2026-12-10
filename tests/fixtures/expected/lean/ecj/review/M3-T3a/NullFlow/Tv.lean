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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#afterSureNpe([[I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#freshRows(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#loopNull([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#maybeNullTested([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#nullCopy(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#nullRowRead([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#nullThenAssign([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#nullThenCheck(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#retNullDead([I)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NullFlow#storeNullDead([[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#afterSureNpe([[I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#freshRows(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#loopNull([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#maybeNullTested([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullCopy(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullRowRead([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullThenAssign([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullThenCheck(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#retNullDead([I)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#storeNullDead([[II)V"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V"

achates_tv_active_leaf "active:review.NullFlow#afterSureNpe([[I)V:0" ["review.NullFlow#afterSureNpe([[I)V"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0") "review.NullFlow#afterSureNpe([[I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V" (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V" (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0") "review.NullFlow#afterSureNpe([[I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#afterSureNpe([[I)V:0") "review.NullFlow#afterSureNpe([[I)V"

achates_tv_words _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#freshRows(II)I"

achates_tv_active_leaf "active:review.NullFlow#freshRows(II)I:0" ["review.NullFlow#freshRows(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0") "review.NullFlow#freshRows(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#freshRows(II)I") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#freshRows(II)I" (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#freshRows(II)I" (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#freshRows(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#freshRows(II)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#freshRows(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0") "review.NullFlow#freshRows(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#freshRows(II)I:0") "review.NullFlow#freshRows(II)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#freshRows(II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#loopNull([II)I"

achates_tv_active_leaf "active:review.NullFlow#loopNull([II)I:0" ["review.NullFlow#loopNull([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0") "review.NullFlow#loopNull([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#loopNull([II)I") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#loopNull([II)I" (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#loopNull([II)I" (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#loopNull([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#loopNull([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#loopNull([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0") "review.NullFlow#loopNull([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#loopNull([II)I:0") "review.NullFlow#loopNull([II)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#loopNull([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I"

achates_tv_active_leaf "active:review.NullFlow#maybeNullTested([II)I:0" ["review.NullFlow#maybeNullTested([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0") "review.NullFlow#maybeNullTested([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I" (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I" (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0") "review.NullFlow#maybeNullTested([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#maybeNullTested([II)I:0") "review.NullFlow#maybeNullTested([II)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#nullCopy(I)I"

achates_tv_active_leaf "active:review.NullFlow#nullCopy(I)I:0" ["review.NullFlow#nullCopy(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0") "review.NullFlow#nullCopy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#nullCopy(I)I") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#nullCopy(I)I" (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#nullCopy(I)I" (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#nullCopy(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#nullCopy(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#nullCopy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0") "review.NullFlow#nullCopy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullCopy(I)I:0") "review.NullFlow#nullCopy(I)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#nullCopy(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I"

achates_tv_active_leaf "active:review.NullFlow#nullRowRead([[II)I:0" ["review.NullFlow#nullRowRead([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0") "review.NullFlow#nullRowRead([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I" (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I" (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0") "review.NullFlow#nullRowRead([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullRowRead([[II)I:0") "review.NullFlow#nullRowRead([[II)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I"

achates_tv_active_leaf "active:review.NullFlow#nullThenAssign([II)I:0" ["review.NullFlow#nullThenAssign([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0") "review.NullFlow#nullThenAssign([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I" (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I" (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0") "review.NullFlow#nullThenAssign([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenAssign([II)I:0") "review.NullFlow#nullThenAssign([II)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I"

achates_tv_active_leaf "active:review.NullFlow#nullThenCheck(I)I:0" ["review.NullFlow#nullThenCheck(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0") "review.NullFlow#nullThenCheck(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I" (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I" (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0") "review.NullFlow#nullThenCheck(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#nullThenCheck(I)I:0") "review.NullFlow#nullThenCheck(I)I"

achates_tv_words _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#retNullDead([I)[I"

achates_tv_active_leaf "active:review.NullFlow#retNullDead([I)[I:0" ["review.NullFlow#retNullDead([I)[I"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0") "review.NullFlow#retNullDead([I)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#retNullDead([I)[I") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#retNullDead([I)[I" (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#retNullDead([I)[I" (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#retNullDead([I)[I"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#retNullDead([I)[I"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#retNullDead([I)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0") "review.NullFlow#retNullDead([I)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#retNullDead([I)[I:0") "review.NullFlow#retNullDead([I)[I"

achates_tv_words _root_.Ir.doc "review.NullFlow#retNullDead([I)[I"

achates_tv_activation_root _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V"

achates_tv_active_leaf "active:review.NullFlow#storeNullDead([[II)V:0" ["review.NullFlow#storeNullDead([[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0") "review.NullFlow#storeNullDead([[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V" (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V" (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_reads _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V"

achates_tv_route_record _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0") "review.NullFlow#storeNullDead([[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NullFlow#storeNullDead([[II)V:0") "review.NullFlow#storeNullDead([[II)V"

achates_tv_words _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.loopNull.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.freshRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.NullFlow.freshRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.NullFlow.freshRows.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V" _root_.review.NullFlow.afterSureNpe

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#freshRows(II)I" _root_.review.NullFlow.freshRows

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#loopNull([II)I" _root_.review.NullFlow.loopNull

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I" _root_.review.NullFlow.maybeNullTested

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#nullCopy(I)I" _root_.review.NullFlow.nullCopy

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I" _root_.review.NullFlow.nullRowRead

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I" _root_.review.NullFlow.nullThenAssign

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I" _root_.review.NullFlow.nullThenCheck

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#retNullDead([I)[I" _root_.review.NullFlow.retNullDead

achates_tv_scalar_entry _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V" _root_.review.NullFlow.storeNullDead

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#afterSureNpe([[I)V" _root_.review.NullFlow.afterSureNpe _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#afterSureNpe([[I)V" _root_.review.NullFlow.afterSureNpe _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#afterSureNpe([[I)V"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem review.NullFlow.afterSureNpe.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#afterSureNpe([[I)V" _root_.review.NullFlow.afterSureNpe [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#freshRows(II)I" _root_.review.NullFlow.freshRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#freshRows(II)I" _root_.review.NullFlow.freshRows _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#freshRows(II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.freshRows.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#freshRows(II)I" _root_.review.NullFlow.freshRows [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#loopNull([II)I" _root_.review.NullFlow.loopNull _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#loopNull([II)I" _root_.review.NullFlow.loopNull _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#loopNull([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.loopNull.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#loopNull([II)I" _root_.review.NullFlow.loopNull [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#maybeNullTested([II)I" _root_.review.NullFlow.maybeNullTested _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#maybeNullTested([II)I" _root_.review.NullFlow.maybeNullTested _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#maybeNullTested([II)I"
-- tv-kinds: cond.cmp,cond.nullcmp,expr.binop,expr.const,expr.load,op.iand,op.icmpne,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.maybeNullTested.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#maybeNullTested([II)I" _root_.review.NullFlow.maybeNullTested [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullCopy(I)I" _root_.review.NullFlow.nullCopy _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullCopy(I)I" _root_.review.NullFlow.nullCopy _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#nullCopy(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iand,op.icmpeq,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.nullCopy.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#nullCopy(I)I" _root_.review.NullFlow.nullCopy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullRowRead([[II)I" _root_.review.NullFlow.nullRowRead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullRowRead([[II)I" _root_.review.NullFlow.nullRowRead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#nullRowRead([[II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.nullRowRead.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#nullRowRead([[II)I" _root_.review.NullFlow.nullRowRead [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullThenAssign([II)I" _root_.review.NullFlow.nullThenAssign _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullThenAssign([II)I" _root_.review.NullFlow.nullThenAssign _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#nullThenAssign([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iand,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.nullThenAssign.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#nullThenAssign([II)I" _root_.review.NullFlow.nullThenAssign [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullThenCheck(I)I" _root_.review.NullFlow.nullThenCheck _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#nullThenCheck(I)I" _root_.review.NullFlow.nullThenCheck _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#nullThenCheck(I)I"
-- tv-kinds: cond.nullcmp,expr.const,expr.load,op.isnull,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.nullThenCheck.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#nullThenCheck(I)I" _root_.review.NullFlow.nullThenCheck [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#retNullDead([I)[I" _root_.review.NullFlow.retNullDead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#retNullDead([I)[I" _root_.review.NullFlow.retNullDead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#retNullDead([I)[I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.NullFlow.retNullDead.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#retNullDead([I)[I" _root_.review.NullFlow.retNullDead [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#storeNullDead([[II)V" _root_.review.NullFlow.storeNullDead _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.NullFlow#storeNullDead([[II)V" _root_.review.NullFlow.storeNullDead _root_.Sem.Tv.Direction.backward

-- tv-method: "review.NullFlow#storeNullDead([[II)V"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.arr
-- tv-covered: yes
theorem review.NullFlow.storeNullDead.tv : _root_.Sem.tv _root_.Ir.doc "review.NullFlow#storeNullDead([[II)V" _root_.review.NullFlow.storeNullDead [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
