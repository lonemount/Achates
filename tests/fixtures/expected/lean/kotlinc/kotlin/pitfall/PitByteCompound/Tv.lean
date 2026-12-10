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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#at127()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#at127()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#at127()I:0" ["pitfall.PitByteCompoundKt#at127()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0") "pitfall.PitByteCompoundKt#at127()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0") "pitfall.PitByteCompoundKt#at127()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#at127()I:0") "pitfall.PitByteCompoundKt#at127()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#atMinus128()I:0" ["pitfall.PitByteCompoundKt#atMinus128()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0") "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0") "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#atMinus128()I:0") "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#incInto(B)I:0" ["pitfall.PitByteCompoundKt#incInto(B)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0") "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0") "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incInto(B)I:0") "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#incPost(B)B:0" ["pitfall.PitByteCompoundKt#incPost(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0") "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0") "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#incPost(B)B:0") "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#loopInc(I)I:0" ["pitfall.PitByteCompoundKt#loopInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0") "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0") "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopInc(I)I:0") "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0" ["pitfall.PitByteCompoundKt#loopWrap(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0") "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0") "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#loopWrap(II)I:0") "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0" ["pitfall.PitByteCompoundKt#plusOneAssign(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0") "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0") "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneAssign(B)B:0") "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0" ["pitfall.PitByteCompoundKt#plusOneCast(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0") "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0") "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#plusOneCast(B)B:0") "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_active_leaf "active:pitfall.PitByteCompoundKt#times2(B)B:0" ["pitfall.PitByteCompoundKt#times2(B)B"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0") "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B" (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_route_record _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0") "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitByteCompoundKt#times2(B)B:0") "pitfall.PitByteCompoundKt#times2(B)B"

achates_tv_words _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompoundKt.loopInc.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteCompoundKt.loopInc.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompoundKt.loopInc.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompoundKt.loopWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitByteCompoundKt.loopWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitByteCompoundKt.loopWrap.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I" _root_.pitfall.PitByteCompoundKt.at127

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I" _root_.pitfall.PitByteCompoundKt.atMinus128

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I" _root_.pitfall.PitByteCompoundKt.incInto

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B" _root_.pitfall.PitByteCompoundKt.incPost

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I" _root_.pitfall.PitByteCompoundKt.loopInc

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I" _root_.pitfall.PitByteCompoundKt.loopWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B" _root_.pitfall.PitByteCompoundKt.plusOneAssign

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B" _root_.pitfall.PitByteCompoundKt.plusOneCast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B" _root_.pitfall.PitByteCompoundKt.times2

-- tv-method: "pitfall.PitByteCompoundKt#at127()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.at127.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#at127()I" _root_.pitfall.PitByteCompoundKt.at127 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#atMinus128()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.atMinus128.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#atMinus128()I" _root_.pitfall.PitByteCompoundKt.atMinus128 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#incInto(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.incInto.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#incInto(B)I" _root_.pitfall.PitByteCompoundKt.incInto [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#incPost(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.incPost.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#incPost(B)B" _root_.pitfall.PitByteCompoundKt.incPost [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#loopInc(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.loopInc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#loopInc(I)I" _root_.pitfall.PitByteCompoundKt.loopInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#loopWrap(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.loopWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#loopWrap(II)I" _root_.pitfall.PitByteCompoundKt.loopWrap [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#plusOneAssign(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.plusOneAssign.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneAssign(B)B" _root_.pitfall.PitByteCompoundKt.plusOneAssign [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#plusOneCast(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.plusOneCast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#plusOneCast(B)B" _root_.pitfall.PitByteCompoundKt.plusOneCast [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitByteCompoundKt#times2(B)B"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.imul,op.ofByte,op.toByte,place.local,stmt.assign,stmt.return,type.B,type.I
-- tv-covered: yes
theorem pitfall.PitByteCompoundKt.times2.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitByteCompoundKt#times2(B)B" _root_.pitfall.PitByteCompoundKt.times2 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
