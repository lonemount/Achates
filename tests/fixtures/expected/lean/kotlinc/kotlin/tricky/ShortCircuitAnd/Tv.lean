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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0" ["tricky.ShortCircuitAndKt#both(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0") "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0") "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#both(ZZ)Z:0") "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0" ["tricky.ShortCircuitAndKt#conditionAnd(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0") "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0") "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#conditionAnd(II)I:0") "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#inRange(III)Z:0" ["tricky.ShortCircuitAndKt#inRange(III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0") "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0") "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#inRange(III)Z:0") "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0" ["tricky.ShortCircuitAndKt#longAnd(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0") "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0") "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#longAnd(JJ)Z:0") "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0" ["tricky.ShortCircuitAndKt#loopCondition(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0") "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0") "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#loopCondition(I)I:0") "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0" ["tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0") "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0") "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#negatedOperand(ZZ)I:0") "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0" ["tricky.ShortCircuitAndKt#threeAnd(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0") "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I" (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0") "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#threeAnd(III)I:0") "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0" ["tricky.ShortCircuitAndKt#viaLocal(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0") "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0") "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAndKt#viaLocal(II)Z:0") "tricky.ShortCircuitAndKt#viaLocal(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitAndKt.loopCondition.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ShortCircuitAndKt.loopCondition.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitAndKt.loopCondition.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z" _root_.tricky.ShortCircuitAndKt.both

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I" _root_.tricky.ShortCircuitAndKt.conditionAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z" _root_.tricky.ShortCircuitAndKt.inRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z" _root_.tricky.ShortCircuitAndKt.longAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I" _root_.tricky.ShortCircuitAndKt.loopCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitAndKt.negatedOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I" _root_.tricky.ShortCircuitAndKt.threeAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z" _root_.tricky.ShortCircuitAndKt.viaLocal

-- tv-method: "tricky.ShortCircuitAndKt#both(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.both.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#both(ZZ)Z" _root_.tricky.ShortCircuitAndKt.both [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#conditionAnd(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.conditionAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#conditionAnd(II)I" _root_.tricky.ShortCircuitAndKt.conditionAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#inRange(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.inRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#inRange(III)Z" _root_.tricky.ShortCircuitAndKt.inRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#longAnd(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmplt,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.longAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#longAnd(JJ)Z" _root_.tricky.ShortCircuitAndKt.longAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#loopCondition(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.loopCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#loopCondition(I)I" _root_.tricky.ShortCircuitAndKt.loopCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.negatedOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitAndKt.negatedOperand [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#threeAnd(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.threeAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#threeAnd(III)I" _root_.tricky.ShortCircuitAndKt.threeAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAndKt#viaLocal(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAndKt.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAndKt#viaLocal(II)Z" _root_.tricky.ShortCircuitAndKt.viaLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
