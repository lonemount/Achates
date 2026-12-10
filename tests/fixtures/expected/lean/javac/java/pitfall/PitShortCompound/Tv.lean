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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#at32767()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#atMin()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#incPost(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShortCompound#times2(S)S"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#at32767()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#atMin()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#incPost(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShortCompound#times2(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#at32767()I"

achates_tv_active_leaf "active:pitfall.PitShortCompound#at32767()I:0" ["pitfall.PitShortCompound#at32767()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0") "pitfall.PitShortCompound#at32767()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#at32767()I") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#at32767()I" (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#at32767()I" (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#at32767()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#at32767()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#at32767()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0") "pitfall.PitShortCompound#at32767()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#at32767()I:0") "pitfall.PitShortCompound#at32767()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#at32767()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#atMin()I"

achates_tv_active_leaf "active:pitfall.PitShortCompound#atMin()I:0" ["pitfall.PitShortCompound#atMin()I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0") "pitfall.PitShortCompound#atMin()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#atMin()I") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#atMin()I" (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#atMin()I" (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#atMin()I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#atMin()I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#atMin()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0") "pitfall.PitShortCompound#atMin()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#atMin()I:0") "pitfall.PitShortCompound#atMin()I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#atMin()I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompound#incPost(S)S:0" ["pitfall.PitShortCompound#incPost(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0") "pitfall.PitShortCompound#incPost(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0") "pitfall.PitShortCompound#incPost(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#incPost(S)S:0") "pitfall.PitShortCompound#incPost(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_active_leaf "active:pitfall.PitShortCompound#loopInc(I)I:0" ["pitfall.PitShortCompound#loopInc(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0") "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I" (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I" (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0") "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopInc(I)I:0") "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_active_leaf "active:pitfall.PitShortCompound#loopWrap(II)I:0" ["pitfall.PitShortCompound#loopWrap(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0") "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I" (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0") "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#loopWrap(II)I:0") "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompound#plusOneAssign(S)S:0" ["pitfall.PitShortCompound#plusOneAssign(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0") "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0") "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneAssign(S)S:0") "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompound#plusOneCast(S)S:0" ["pitfall.PitShortCompound#plusOneCast(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0") "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0") "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#plusOneCast(S)S:0") "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S"

achates_tv_active_leaf "active:pitfall.PitShortCompound#times2(S)S:0" ["pitfall.PitShortCompound#times2(S)S"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0") "pitfall.PitShortCompound#times2(S)S"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S" (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0") "pitfall.PitShortCompound#times2(S)S"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShortCompound#times2(S)S:0") "pitfall.PitShortCompound#times2(S)S"

achates_tv_words _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompound.loopInc.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitShortCompound.loopInc.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompound.loopInc.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompound.loopWrap.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.pitfall.PitShortCompound.loopWrap.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.pitfall.PitShortCompound.loopWrap.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#at32767()I" _root_.pitfall.PitShortCompound.at32767

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#atMin()I" _root_.pitfall.PitShortCompound.atMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S" _root_.pitfall.PitShortCompound.incPost

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I" _root_.pitfall.PitShortCompound.loopInc

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I" _root_.pitfall.PitShortCompound.loopWrap

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S" _root_.pitfall.PitShortCompound.plusOneAssign

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S" _root_.pitfall.PitShortCompound.plusOneCast

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S" _root_.pitfall.PitShortCompound.times2

-- tv-method: "pitfall.PitShortCompound#at32767()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompound.at32767.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#at32767()I" _root_.pitfall.PitShortCompound.at32767 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#atMin()I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompound.atMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#atMin()I" _root_.pitfall.PitShortCompound.atMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#incPost(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompound.incPost.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#incPost(S)S" _root_.pitfall.PitShortCompound.incPost [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#loopInc(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompound.loopInc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#loopInc(I)I" _root_.pitfall.PitShortCompound.loopInc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#loopWrap(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitShortCompound.loopWrap.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#loopWrap(II)I" _root_.pitfall.PitShortCompound.loopWrap [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#plusOneAssign(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompound.plusOneAssign.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#plusOneAssign(S)S" _root_.pitfall.PitShortCompound.plusOneAssign [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#plusOneCast(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.iadd,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompound.plusOneCast.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#plusOneCast(S)S" _root_.pitfall.PitShortCompound.plusOneCast [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShortCompound#times2(S)S"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2s,op.imul,op.ofShort,op.toShort,place.local,stmt.assign,stmt.return,type.I,type.S
-- tv-covered: yes
theorem pitfall.PitShortCompound.times2.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShortCompound#times2(S)S" _root_.pitfall.PitShortCompound.times2 [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
