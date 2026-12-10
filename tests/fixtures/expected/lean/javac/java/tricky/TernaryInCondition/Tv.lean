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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_active_leaf "active:tricky.TernaryInCondition#booleanArms(ZII)I:0" ["tricky.TernaryInCondition#booleanArms(ZII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0") "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I" (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I" (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0") "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#booleanArms(ZII)I:0") "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_active_leaf "active:tricky.TernaryInCondition#bothSides(IIII)I:0" ["tricky.TernaryInCondition#bothSides(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0") "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I" (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I" (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0") "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#bothSides(IIII)I:0") "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_active_leaf "active:tricky.TernaryInCondition#insideLoopTest(I)I:0" ["tricky.TernaryInCondition#insideLoopTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0") "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I" (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I" (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0") "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#insideLoopTest(I)I:0") "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_active_leaf "active:tricky.TernaryInCondition#minNegative(II)I:0" ["tricky.TernaryInCondition#minNegative(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0") "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I" (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I" (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0") "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#minNegative(II)I:0") "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_active_leaf "active:tricky.TernaryInCondition#operandOfIf(III)I:0" ["tricky.TernaryInCondition#operandOfIf(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0") "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I" (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I" (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0") "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#operandOfIf(III)I:0") "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_active_leaf "active:tricky.TernaryInCondition#whileTest(I)I:0" ["tricky.TernaryInCondition#whileTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0") "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I" (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I" (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0") "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.TernaryInCondition#whileTest(I)I:0") "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_words _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.insideLoopTest.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.TernaryInCondition.whileTest.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I" _root_.tricky.TernaryInCondition.booleanArms

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I" _root_.tricky.TernaryInCondition.bothSides

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I" _root_.tricky.TernaryInCondition.insideLoopTest

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I" _root_.tricky.TernaryInCondition.minNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I" _root_.tricky.TernaryInCondition.operandOfIf

achates_tv_scalar_entry _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I" _root_.tricky.TernaryInCondition.whileTest

-- tv-method: "tricky.TernaryInCondition#booleanArms(ZII)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpgt,op.ofBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.TernaryInCondition.booleanArms.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInCondition#booleanArms(ZII)I" _root_.tricky.TernaryInCondition.booleanArms [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInCondition#bothSides(IIII)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInCondition.bothSides.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInCondition#bothSides(IIII)I" _root_.tricky.TernaryInCondition.bothSides [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInCondition#insideLoopTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,op.icmplt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInCondition.insideLoopTest.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInCondition#insideLoopTest(I)I" _root_.tricky.TernaryInCondition.insideLoopTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInCondition#minNegative(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInCondition.minNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInCondition#minNegative(II)I" _root_.tricky.TernaryInCondition.minNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInCondition#operandOfIf(III)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInCondition.operandOfIf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInCondition#operandOfIf(III)I" _root_.tricky.TernaryInCondition.operandOfIf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.TernaryInCondition#whileTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.TernaryInCondition.whileTest.tv : _root_.Sem.tv _root_.Ir.doc "tricky.TernaryInCondition#whileTest(I)I" _root_.tricky.TernaryInCondition.whileTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
