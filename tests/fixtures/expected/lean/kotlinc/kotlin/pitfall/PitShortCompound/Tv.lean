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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#at32767()I:0" ["pitfall.PitShortCompoundKt#at32767()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0") "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0") "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#at32767()I:0") "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#atMin()I:0" ["pitfall.PitShortCompoundKt#atMin()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0") "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0") "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#atMin()I:0") "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#incPost(S)S:0" ["pitfall.PitShortCompoundKt#incPost(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0") "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0") "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#incPost(S)S:0") "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#loopInc(I)I:0" ["pitfall.PitShortCompoundKt#loopInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0") "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0") "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopInc(I)I:0") "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0" ["pitfall.PitShortCompoundKt#loopWrap(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0") "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0") "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#loopWrap(II)I:0") "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0" ["pitfall.PitShortCompoundKt#plusOneAssign(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0") "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0") "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneAssign(S)S:0") "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0" ["pitfall.PitShortCompoundKt#plusOneCast(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0") "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0") "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#plusOneCast(S)S:0") "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompoundKt#times2(S)S:0" ["pitfall.PitShortCompoundKt#times2(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0") "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S" (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0") "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompoundKt#times2(S)S:0") "pitfall.PitShortCompoundKt#times2(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompoundKt.loopInc.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitShortCompoundKt.loopInc.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompoundKt.loopInc.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompoundKt.loopWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitShortCompoundKt.loopWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompoundKt.loopWrap.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I" _root_.pitfall.PitShortCompoundKt.at32767

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I" _root_.pitfall.PitShortCompoundKt.atMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S" _root_.pitfall.PitShortCompoundKt.incPost

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I" _root_.pitfall.PitShortCompoundKt.loopInc

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I" _root_.pitfall.PitShortCompoundKt.loopWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S" _root_.pitfall.PitShortCompoundKt.plusOneAssign

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S" _root_.pitfall.PitShortCompoundKt.plusOneCast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S" _root_.pitfall.PitShortCompoundKt.times2

-- tv-method: "pitfall.PitShortCompoundKt#at32767()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.at32767.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#at32767()I" _root_.pitfall.PitShortCompoundKt.at32767 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#atMin()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.atMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#atMin()I" _root_.pitfall.PitShortCompoundKt.atMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#incPost(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.incPost.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#incPost(S)S" _root_.pitfall.PitShortCompoundKt.incPost [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#loopInc(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.loopInc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#loopInc(I)I" _root_.pitfall.PitShortCompoundKt.loopInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#loopWrap(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.loopWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#loopWrap(II)I" _root_.pitfall.PitShortCompoundKt.loopWrap [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#plusOneAssign(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.plusOneAssign.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneAssign(S)S" _root_.pitfall.PitShortCompoundKt.plusOneAssign [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#plusOneCast(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.plusOneCast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#plusOneCast(S)S" _root_.pitfall.PitShortCompoundKt.plusOneCast [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompoundKt#times2(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompoundKt.times2.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompoundKt#times2(S)S" _root_.pitfall.PitShortCompoundKt.times2 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
