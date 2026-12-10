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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0" ["review.SwitchBreaks#breakLoopFromSwitch(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0") "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I" (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I" (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0") "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breakLoopFromSwitch(II)I:0") "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0" ["review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0") "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I" (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I" (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0") "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I:0") "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#breaksNextToDefault(II)I:0" ["review.SwitchBreaks#breaksNextToDefault(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0") "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I" (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I" (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0") "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#breaksNextToDefault(II)I:0") "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#continueInSwitch(II)I:0" ["review.SwitchBreaks#continueInSwitch(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0") "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I" (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I" (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0") "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#continueInSwitch(II)I:0") "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#defaultIsBreak(II)I:0" ["review.SwitchBreaks#defaultIsBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0") "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I" (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I" (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0") "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#defaultIsBreak(II)I:0") "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#everyArmBreaks(II)I:0" ["review.SwitchBreaks#everyArmBreaks(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0") "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I" (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I" (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0") "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#everyArmBreaks(II)I:0") "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0" ["review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0") "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I" (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I" (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0") "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I:0") "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0" ["review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0") "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I" (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I" (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0") "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#nestedSwitchBreaksOuter(II)I:0") "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0" ["review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0") "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I" (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I" (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0") "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#returnsAndContinuesInSwitch(II)I:0") "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_active_leaf "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0" ["review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0") "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I" (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I" (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_route_record _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0") "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I:0") "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_words _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.breakLoopFromSwitch.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.continueInSwitch.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.loop2 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SwitchBreaks.returnsAndContinuesInSwitch.loop2 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I" _root_.review.SwitchBreaks.breakLoopFromSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I" _root_.review.SwitchBreaks.breaksBeforeAndAfterDefault

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I" _root_.review.SwitchBreaks.breaksNextToDefault

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I" _root_.review.SwitchBreaks.continueInSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I" _root_.review.SwitchBreaks.defaultIsBreak

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I" _root_.review.SwitchBreaks.everyArmBreaks

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I" _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I" _root_.review.SwitchBreaks.nestedSwitchBreaksOuter

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I" _root_.review.SwitchBreaks.returnsAndContinuesInSwitch

achates_tv_scalar_entry _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I" _root_.review.SwitchBreaks.switchFallsIntoDefaultThenBreak

-- tv-method: "review.SwitchBreaks#breakLoopFromSwitch(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.breakLoopFromSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#breakLoopFromSwitch(II)I" _root_.review.SwitchBreaks.breakLoopFromSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.breaksBeforeAndAfterDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#breaksBeforeAndAfterDefault(II)I" _root_.review.SwitchBreaks.breaksBeforeAndAfterDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#breaksNextToDefault(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.breaksNextToDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#breaksNextToDefault(II)I" _root_.review.SwitchBreaks.breaksNextToDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#continueInSwitch(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.continueInSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#continueInSwitch(II)I" _root_.review.SwitchBreaks.continueInSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#defaultIsBreak(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.defaultIsBreak.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#defaultIsBreak(II)I" _root_.review.SwitchBreaks.defaultIsBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#everyArmBreaks(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.everyArmBreaks.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#everyArmBreaks(II)I" _root_.review.SwitchBreaks.everyArmBreaks [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#labeledContinueFromSwitchInInnerLoop(II)I" _root_.review.SwitchBreaks.labeledContinueFromSwitchInInnerLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.nestedSwitchBreaksOuter.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#nestedSwitchBreaksOuter(II)I" _root_.review.SwitchBreaks.nestedSwitchBreaksOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.irem,op.isub,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.continue,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.returnsAndContinuesInSwitch.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#returnsAndContinuesInSwitch(II)I" _root_.review.SwitchBreaks.returnsAndContinuesInSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SwitchBreaks.switchFallsIntoDefaultThenBreak.tv : _root_.Sem.tv _root_.Ir.doc "review.SwitchBreaks#switchFallsIntoDefaultThenBreak(II)I" _root_.review.SwitchBreaks.switchFallsIntoDefaultThenBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
