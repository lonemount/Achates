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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#both(ZZ)Z:0" ["tricky.ShortCircuitAnd#both(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0") "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0") "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#both(ZZ)Z:0") "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0" ["tricky.ShortCircuitAnd#conditionAnd(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0") "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0") "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#conditionAnd(II)I:0") "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#inRange(III)Z:0" ["tricky.ShortCircuitAnd#inRange(III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0") "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0") "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#inRange(III)Z:0") "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0" ["tricky.ShortCircuitAnd#longAnd(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0") "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0") "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#longAnd(JJ)Z:0") "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#loopCondition(I)I:0" ["tricky.ShortCircuitAnd#loopCondition(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0") "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0") "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#loopCondition(I)I:0") "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0" ["tricky.ShortCircuitAnd#negatedOperand(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0") "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0") "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#negatedOperand(ZZ)I:0") "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#threeAnd(III)I:0" ["tricky.ShortCircuitAnd#threeAnd(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0") "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I" (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0") "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#threeAnd(III)I:0") "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0" ["tricky.ShortCircuitAnd#viaLocal(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0") "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0") "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitAnd#viaLocal(II)Z:0") "tricky.ShortCircuitAnd#viaLocal(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitAnd.loopCondition.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ShortCircuitAnd.loopCondition.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitAnd.loopCondition.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z" _root_.tricky.ShortCircuitAnd.both

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I" _root_.tricky.ShortCircuitAnd.conditionAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z" _root_.tricky.ShortCircuitAnd.inRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z" _root_.tricky.ShortCircuitAnd.longAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I" _root_.tricky.ShortCircuitAnd.loopCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitAnd.negatedOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I" _root_.tricky.ShortCircuitAnd.threeAnd

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z" _root_.tricky.ShortCircuitAnd.viaLocal

-- tv-method: "tricky.ShortCircuitAnd#both(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.both.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#both(ZZ)Z" _root_.tricky.ShortCircuitAnd.both [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#conditionAnd(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.conditionAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#conditionAnd(II)I" _root_.tricky.ShortCircuitAnd.conditionAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#inRange(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.inRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#inRange(III)Z" _root_.tricky.ShortCircuitAnd.inRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#longAnd(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.icmplt,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.longAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#longAnd(JJ)Z" _root_.tricky.ShortCircuitAnd.longAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#loopCondition(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.loopCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#loopCondition(I)I" _root_.tricky.ShortCircuitAnd.loopCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#negatedOperand(ZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.negatedOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitAnd.negatedOperand [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#threeAnd(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.threeAnd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#threeAnd(III)I" _root_.tricky.ShortCircuitAnd.threeAnd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitAnd#viaLocal(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitAnd.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitAnd#viaLocal(II)Z" _root_.tricky.ShortCircuitAnd.viaLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
