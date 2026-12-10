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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0" ["tricky.ShortCircuitOrKt#conditionOr(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0") "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0") "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#conditionOr(II)I:0") "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0" ["tricky.ShortCircuitOrKt#either(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0") "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0") "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#either(ZZ)Z:0") "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0" ["tricky.ShortCircuitOrKt#longOr(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0") "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0") "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#longOr(JJ)Z:0") "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0" ["tricky.ShortCircuitOrKt#loopCondition(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0") "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0") "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#loopCondition(I)I:0") "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0" ["tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0") "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0") "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#negatedOperand(ZZ)I:0") "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0" ["tricky.ShortCircuitOrKt#outOfRange(III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0") "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0") "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#outOfRange(III)Z:0") "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#threeOr(III)I:0" ["tricky.ShortCircuitOrKt#threeOr(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0") "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I" (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0") "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#threeOr(III)I:0") "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0" ["tricky.ShortCircuitOrKt#viaLocal(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0") "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0") "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOrKt#viaLocal(II)Z:0") "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOrKt.loopCondition.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I" _root_.tricky.ShortCircuitOrKt.conditionOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z" _root_.tricky.ShortCircuitOrKt.either

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z" _root_.tricky.ShortCircuitOrKt.longOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I" _root_.tricky.ShortCircuitOrKt.loopCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitOrKt.negatedOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z" _root_.tricky.ShortCircuitOrKt.outOfRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I" _root_.tricky.ShortCircuitOrKt.threeOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z" _root_.tricky.ShortCircuitOrKt.viaLocal

-- tv-method: "tricky.ShortCircuitOrKt#conditionOr(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.conditionOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#conditionOr(II)I" _root_.tricky.ShortCircuitOrKt.conditionOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#either(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.either.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#either(ZZ)Z" _root_.tricky.ShortCircuitOrKt.either [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#longOr(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.longOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#longOr(JJ)Z" _root_.tricky.ShortCircuitOrKt.longOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#loopCondition(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.loopCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#loopCondition(I)I" _root_.tricky.ShortCircuitOrKt.loopCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.negatedOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitOrKt.negatedOperand [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#outOfRange(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.outOfRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#outOfRange(III)Z" _root_.tricky.ShortCircuitOrKt.outOfRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#threeOr(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.threeOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#threeOr(III)I" _root_.tricky.ShortCircuitOrKt.threeOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOrKt#viaLocal(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOrKt.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOrKt#viaLocal(II)Z" _root_.tricky.ShortCircuitOrKt.viaLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
