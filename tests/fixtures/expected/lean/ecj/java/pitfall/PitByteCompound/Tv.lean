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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#at127()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#atMinus128()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#incInto(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#incPost(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompound#times2(B)B"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#at127()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#atMinus128()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#incInto(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#incPost(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompound#times2(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#at127()I"

achates_tv_active_leaf "active:pitfall.PitByteCompound#at127()I:0" ["pitfall.PitByteCompound#at127()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0") "pitfall.PitByteCompound#at127()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#at127()I") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#at127()I" (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#at127()I" (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#at127()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#at127()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#at127()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0") "pitfall.PitByteCompound#at127()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#at127()I:0") "pitfall.PitByteCompound#at127()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#at127()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I"

achates_tv_active_leaf "active:pitfall.PitByteCompound#atMinus128()I:0" ["pitfall.PitByteCompound#atMinus128()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0") "pitfall.PitByteCompound#atMinus128()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I" (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I" (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0") "pitfall.PitByteCompound#atMinus128()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#atMinus128()I:0") "pitfall.PitByteCompound#atMinus128()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I"

achates_tv_active_leaf "active:pitfall.PitByteCompound#incInto(B)I:0" ["pitfall.PitByteCompound#incInto(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0") "pitfall.PitByteCompound#incInto(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I" (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I" (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0") "pitfall.PitByteCompound#incInto(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incInto(B)I:0") "pitfall.PitByteCompound#incInto(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompound#incPost(B)B:0" ["pitfall.PitByteCompound#incPost(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0") "pitfall.PitByteCompound#incPost(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0") "pitfall.PitByteCompound#incPost(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#incPost(B)B:0") "pitfall.PitByteCompound#incPost(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCompound#loopInc(I)I:0" ["pitfall.PitByteCompound#loopInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0") "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I" (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I" (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0") "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopInc(I)I:0") "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_active_leaf "active:pitfall.PitByteCompound#loopWrap(II)I:0" ["pitfall.PitByteCompound#loopWrap(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0") "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0") "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#loopWrap(II)I:0") "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompound#plusOneAssign(B)B:0" ["pitfall.PitByteCompound#plusOneAssign(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0") "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0") "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneAssign(B)B:0") "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompound#plusOneCast(B)B:0" ["pitfall.PitByteCompound#plusOneCast(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0") "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0") "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#plusOneCast(B)B:0") "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompound#times2(B)B:0" ["pitfall.PitByteCompound#times2(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0") "pitfall.PitByteCompound#times2(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B" (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0") "pitfall.PitByteCompound#times2(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompound#times2(B)B:0") "pitfall.PitByteCompound#times2(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompound.loopInc.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteCompound.loopInc.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompound.loopInc.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompound.loopWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteCompound.loopWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompound.loopWrap.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#at127()I" _root_.pitfall.PitByteCompound.at127

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I" _root_.pitfall.PitByteCompound.atMinus128

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I" _root_.pitfall.PitByteCompound.incInto

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B" _root_.pitfall.PitByteCompound.incPost

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I" _root_.pitfall.PitByteCompound.loopInc

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I" _root_.pitfall.PitByteCompound.loopWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B" _root_.pitfall.PitByteCompound.plusOneAssign

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B" _root_.pitfall.PitByteCompound.plusOneCast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B" _root_.pitfall.PitByteCompound.times2

-- tv-method: "pitfall.PitByteCompound#at127()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.at127.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#at127()I" _root_.pitfall.PitByteCompound.at127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#atMinus128()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.atMinus128.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#atMinus128()I" _root_.pitfall.PitByteCompound.atMinus128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#incInto(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.incInto.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#incInto(B)I" _root_.pitfall.PitByteCompound.incInto [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#incPost(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.incPost.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#incPost(B)B" _root_.pitfall.PitByteCompound.incPost [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#loopInc(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.loopInc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#loopInc(I)I" _root_.pitfall.PitByteCompound.loopInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#loopWrap(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.loopWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#loopWrap(II)I" _root_.pitfall.PitByteCompound.loopWrap [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#plusOneAssign(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.plusOneAssign.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#plusOneAssign(B)B" _root_.pitfall.PitByteCompound.plusOneAssign [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#plusOneCast(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.plusOneCast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#plusOneCast(B)B" _root_.pitfall.PitByteCompound.plusOneCast [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompound#times2(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.imul,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompound.times2.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompound#times2(B)B" _root_.pitfall.PitByteCompound.times2 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
