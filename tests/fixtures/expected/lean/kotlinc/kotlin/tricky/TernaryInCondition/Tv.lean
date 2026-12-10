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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_active_leaf "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0" ["tricky.TernaryInConditionKt#booleanArms(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0") "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0") "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#booleanArms(ZII)I:0") "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_active_leaf "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0" ["tricky.TernaryInConditionKt#bothSides(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0") "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0") "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#bothSides(IIII)I:0") "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_active_leaf "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0" ["tricky.TernaryInConditionKt#insideLoopTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0") "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0") "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#insideLoopTest(I)I:0") "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_active_leaf "active:tricky.TernaryInConditionKt#minNegative(II)I:0" ["tricky.TernaryInConditionKt#minNegative(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0") "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0") "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#minNegative(II)I:0") "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_active_leaf "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0" ["tricky.TernaryInConditionKt#operandOfIf(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0") "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0") "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#operandOfIf(III)I:0") "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_active_leaf "active:tricky.TernaryInConditionKt#whileTest(I)I:0" ["tricky.TernaryInConditionKt#whileTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0") "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I" (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0") "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInConditionKt#whileTest(I)I:0") "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.insideLoopTest.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInConditionKt.whileTest.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I" _root_.tricky.TernaryInConditionKt.booleanArms

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I" _root_.tricky.TernaryInConditionKt.bothSides

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I" _root_.tricky.TernaryInConditionKt.insideLoopTest

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I" _root_.tricky.TernaryInConditionKt.minNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I" _root_.tricky.TernaryInConditionKt.operandOfIf

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I" _root_.tricky.TernaryInConditionKt.whileTest

-- tv-method: "tricky.TernaryInConditionKt#booleanArms(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmple,op.ofBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryInConditionKt.booleanArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInConditionKt#booleanArms(ZII)I" _root_.tricky.TernaryInConditionKt.booleanArms [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInConditionKt#bothSides(IIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInConditionKt.bothSides.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInConditionKt#bothSides(IIII)I" _root_.tricky.TernaryInConditionKt.bothSides [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInConditionKt#insideLoopTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInConditionKt.insideLoopTest.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInConditionKt#insideLoopTest(I)I" _root_.tricky.TernaryInConditionKt.insideLoopTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInConditionKt#minNegative(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInConditionKt.minNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInConditionKt#minNegative(II)I" _root_.tricky.TernaryInConditionKt.minNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInConditionKt#operandOfIf(III)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInConditionKt.operandOfIf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInConditionKt#operandOfIf(III)I" _root_.tricky.TernaryInConditionKt.operandOfIf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInConditionKt#whileTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInConditionKt.whileTest.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInConditionKt#whileTest(I)I" _root_.tricky.TernaryInConditionKt.whileTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
