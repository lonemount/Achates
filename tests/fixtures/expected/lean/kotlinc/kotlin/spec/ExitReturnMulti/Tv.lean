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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#afterWrite(I)I:0" ["spec.ExitReturnMultiKt#afterWrite(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0") "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0") "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#afterWrite(I)I:0") "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0" ["spec.ExitReturnMultiKt#boolMulti(II)Z"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0") "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z" (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z" (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0") "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#boolMulti(II)Z:0") "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#firstNeg(II)I:0" ["spec.ExitReturnMultiKt#firstNeg(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0") "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0") "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#firstNeg(II)I:0") "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#inLoop(I)I:0" ["spec.ExitReturnMultiKt#inLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0") "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0") "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inLoop(I)I:0") "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0" ["spec.ExitReturnMultiKt#inNestedLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0") "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0") "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inNestedLoop(I)I:0") "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#inSwitch(I)I:0" ["spec.ExitReturnMultiKt#inSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0") "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0") "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#inSwitch(I)I:0") "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0" ["spec.ExitReturnMultiKt#longMulti(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0") "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J" (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J" (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0") "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#longMulti(JJ)J:0") "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#mixedExits(I)I:0" ["spec.ExitReturnMultiKt#mixedExits(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0") "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0") "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#mixedExits(I)I:0") "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_active_leaf "active:spec.ExitReturnMultiKt#threeWay(I)I:0" ["spec.ExitReturnMultiKt#threeWay(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0") "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I" (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0") "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ExitReturnMultiKt#threeWay(I)I:0") "spec.ExitReturnMultiKt#threeWay(I)I"

achates_tv_words _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.inLoop.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMultiKt.inLoop.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.inLoop.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.inNestedLoop.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMultiKt.inNestedLoop.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.inNestedLoop.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.inNestedLoop.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMultiKt.inNestedLoop.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.inNestedLoop.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.mixedExits.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.ExitReturnMultiKt.mixedExits.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.ExitReturnMultiKt.mixedExits.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I" _root_.spec.ExitReturnMultiKt.afterWrite

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z" _root_.spec.ExitReturnMultiKt.boolMulti

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I" _root_.spec.ExitReturnMultiKt.firstNeg

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I" _root_.spec.ExitReturnMultiKt.inLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I" _root_.spec.ExitReturnMultiKt.inNestedLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I" _root_.spec.ExitReturnMultiKt.inSwitch

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J" _root_.spec.ExitReturnMultiKt.longMulti

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I" _root_.spec.ExitReturnMultiKt.mixedExits

achates_tv_scalar_entry _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I" _root_.spec.ExitReturnMultiKt.threeWay

-- tv-method: "spec.ExitReturnMultiKt#afterWrite(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.imul,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.afterWrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#afterWrite(I)I" _root_.spec.ExitReturnMultiKt.afterWrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#boolMulti(II)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.isub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.boolMulti.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#boolMulti(II)Z" _root_.spec.ExitReturnMultiKt.boolMulti [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#firstNeg(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.firstNeg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#firstNeg(II)I" _root_.spec.ExitReturnMultiKt.firstNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#inLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.inLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#inLoop(I)I" _root_.spec.ExitReturnMultiKt.inLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#inNestedLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.inNestedLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#inNestedLoop(I)I" _root_.spec.ExitReturnMultiKt.inNestedLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#inSwitch(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.inSwitch.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#inSwitch(I)I" _root_.spec.ExitReturnMultiKt.inSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#longMulti(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.icmpge,op.ladd,op.lcmp,op.lsub,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.longMulti.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#longMulti(JJ)J" _root_.spec.ExitReturnMultiKt.longMulti [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#mixedExits(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.icmpgt,op.ineg,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.mixedExits.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#mixedExits(I)I" _root_.spec.ExitReturnMultiKt.mixedExits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ExitReturnMultiKt#threeWay(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.ExitReturnMultiKt.threeWay.tv : _root_.Sem.tv _root_.Ir.doc "spec.ExitReturnMultiKt#threeWay(I)I" _root_.spec.ExitReturnMultiKt.threeWay [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
