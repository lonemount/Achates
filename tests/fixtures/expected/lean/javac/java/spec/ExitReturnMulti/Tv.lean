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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#afterWrite(I)I:0" ["spec.ExitReturnMulti#afterWrite(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0") "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0") "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#afterWrite(I)I:0") "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_active_leaf "active:spec.ExitReturnMulti#boolMulti(II)Z:0" ["spec.ExitReturnMulti#boolMulti(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0") "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z" (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z" (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0") "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#boolMulti(II)Z:0") "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#firstNeg(II)I:0" ["spec.ExitReturnMulti#firstNeg(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0") "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I" (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I" (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0") "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#firstNeg(II)I:0") "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#inLoop(I)I:0" ["spec.ExitReturnMulti#inLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0") "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0") "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inLoop(I)I:0") "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#inNestedLoop(I)I:0" ["spec.ExitReturnMulti#inNestedLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0") "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0") "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inNestedLoop(I)I:0") "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#inSwitch(I)I:0" ["spec.ExitReturnMulti#inSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0") "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0") "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#inSwitch(I)I:0") "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_active_leaf "active:spec.ExitReturnMulti#longMulti(JJ)J:0" ["spec.ExitReturnMulti#longMulti(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0") "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J" (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J" (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0") "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#longMulti(JJ)J:0") "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#mixedExits(I)I:0" ["spec.ExitReturnMulti#mixedExits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0") "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0") "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#mixedExits(I)I:0") "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMulti#threeWay(I)I:0" ["spec.ExitReturnMulti#threeWay(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0") "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I" (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0") "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMulti#threeWay(I)I:0") "spec.ExitReturnMulti#threeWay(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.inLoop.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMulti.inLoop.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.inLoop.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.inNestedLoop.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMulti.inNestedLoop.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.inNestedLoop.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.inNestedLoop.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMulti.inNestedLoop.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.inNestedLoop.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.mixedExits.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMulti.mixedExits.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMulti.mixedExits.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I" _root_.spec.ExitReturnMulti.afterWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z" _root_.spec.ExitReturnMulti.boolMulti

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I" _root_.spec.ExitReturnMulti.firstNeg

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I" _root_.spec.ExitReturnMulti.inLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I" _root_.spec.ExitReturnMulti.inNestedLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I" _root_.spec.ExitReturnMulti.inSwitch

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J" _root_.spec.ExitReturnMulti.longMulti

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I" _root_.spec.ExitReturnMulti.mixedExits

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I" _root_.spec.ExitReturnMulti.threeWay

-- tv-method: "spec.ExitReturnMulti#afterWrite(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.afterWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#afterWrite(I)I" _root_.spec.ExitReturnMulti.afterWrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#boolMulti(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ExitReturnMulti.boolMulti.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#boolMulti(II)Z" _root_.spec.ExitReturnMulti.boolMulti [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#firstNeg(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.firstNeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#firstNeg(II)I" _root_.spec.ExitReturnMulti.firstNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#inLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.inLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#inLoop(I)I" _root_.spec.ExitReturnMulti.inLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#inNestedLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.inNestedLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#inNestedLoop(I)I" _root_.spec.ExitReturnMulti.inNestedLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#inSwitch(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.inSwitch.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#inSwitch(I)I" _root_.spec.ExitReturnMulti.inSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#longMulti(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmpge,op.ladd,op.lcmp,op.lsub,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ExitReturnMulti.longMulti.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#longMulti(JJ)J" _root_.spec.ExitReturnMulti.longMulti [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#mixedExits(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmpgt,op.ineg,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.mixedExits.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#mixedExits(I)I" _root_.spec.ExitReturnMulti.mixedExits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMulti#threeWay(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMulti.threeWay.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMulti#threeWay(I)I" _root_.spec.ExitReturnMulti.threeWay [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
