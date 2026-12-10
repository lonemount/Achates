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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#conditionOr(II)I:0" ["tricky.ShortCircuitOr#conditionOr(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0") "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I" (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I" (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0") "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#conditionOr(II)I:0") "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#either(ZZ)Z:0" ["tricky.ShortCircuitOr#either(ZZ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0") "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0") "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#either(ZZ)Z:0") "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#longOr(JJ)Z:0" ["tricky.ShortCircuitOr#longOr(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0") "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0") "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#longOr(JJ)Z:0") "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#loopCondition(I)I:0" ["tricky.ShortCircuitOr#loopCondition(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0") "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I" (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0") "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#loopCondition(I)I:0") "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0" ["tricky.ShortCircuitOr#negatedOperand(ZZ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0") "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I" (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0") "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#negatedOperand(ZZ)I:0") "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#outOfRange(III)Z:0" ["tricky.ShortCircuitOr#outOfRange(III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0") "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0") "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#outOfRange(III)Z:0") "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#threeOr(III)I:0" ["tricky.ShortCircuitOr#threeOr(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0") "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I" (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I" (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0") "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#threeOr(III)I:0") "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_active_leaf "active:tricky.ShortCircuitOr#viaLocal(II)Z:0" ["tricky.ShortCircuitOr#viaLocal(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0") "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z" (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0") "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ShortCircuitOr#viaLocal(II)Z:0") "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_words _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ShortCircuitOr.loopCondition.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I" _root_.tricky.ShortCircuitOr.conditionOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z" _root_.tricky.ShortCircuitOr.either

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z" _root_.tricky.ShortCircuitOr.longOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I" _root_.tricky.ShortCircuitOr.loopCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitOr.negatedOperand

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z" _root_.tricky.ShortCircuitOr.outOfRange

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I" _root_.tricky.ShortCircuitOr.threeOr

achates_tv_scalar_entry _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z" _root_.tricky.ShortCircuitOr.viaLocal

-- tv-method: "tricky.ShortCircuitOr#conditionOr(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitOr.conditionOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#conditionOr(II)I" _root_.tricky.ShortCircuitOr.conditionOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#either(ZZ)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOr.either.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#either(ZZ)Z" _root_.tricky.ShortCircuitOr.either [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#longOr(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpne,op.lcmp,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOr.longOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#longOr(JJ)Z" _root_.tricky.ShortCircuitOr.longOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#loopCondition(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitOr.loopCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#loopCondition(I)I" _root_.tricky.ShortCircuitOr.loopCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#negatedOperand(ZZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpne,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOr.negatedOperand.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#negatedOperand(ZZ)I" _root_.tricky.ShortCircuitOr.negatedOperand [] [(.inRange 0), (.inRange 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#outOfRange(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmple,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOr.outOfRange.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#outOfRange(III)Z" _root_.tricky.ShortCircuitOr.outOfRange [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#threeOr(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ShortCircuitOr.threeOr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#threeOr(III)I" _root_.tricky.ShortCircuitOr.threeOr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ShortCircuitOr#viaLocal(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpne,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.ShortCircuitOr.viaLocal.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ShortCircuitOr#viaLocal(II)Z" _root_.tricky.ShortCircuitOr.viaLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
