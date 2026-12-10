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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_active_leaf "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0" ["tricky.SwitchContinueInLoop#continueOuter(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0") "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0") "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#continueOuter(I)I:0") "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_active_leaf "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0" ["tricky.SwitchContinueInLoop#doWhileContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0") "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0") "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#doWhileContinue(I)I:0") "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_active_leaf "active:tricky.SwitchContinueInLoop#skipCases(I)I:0" ["tricky.SwitchContinueInLoop#skipCases(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0") "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0") "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#skipCases(I)I:0") "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_active_leaf "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0" ["tricky.SwitchContinueInLoop#whileContinue(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0") "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I" (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0") "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchContinueInLoop#whileContinue(I)I:0") "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop1 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.doWhileContinue.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.skipCases.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.whileContinue.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.SwitchContinueInLoop.continueOuter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.SwitchContinueInLoop.continueOuter.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I" _root_.tricky.SwitchContinueInLoop.continueOuter

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I" _root_.tricky.SwitchContinueInLoop.doWhileContinue

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I" _root_.tricky.SwitchContinueInLoop.skipCases

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I" _root_.tricky.SwitchContinueInLoop.whileContinue

-- tv-method: "tricky.SwitchContinueInLoop#continueOuter(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchContinueInLoop.continueOuter.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchContinueInLoop#continueOuter(I)I" _root_.tricky.SwitchContinueInLoop.continueOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchContinueInLoop#doWhileContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchContinueInLoop.doWhileContinue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchContinueInLoop#doWhileContinue(I)I" _root_.tricky.SwitchContinueInLoop.doWhileContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchContinueInLoop#skipCases(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchContinueInLoop.skipCases.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchContinueInLoop#skipCases(I)I" _root_.tricky.SwitchContinueInLoop.skipCases [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchContinueInLoop#whileContinue(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.ixor,place.local,stmt.assign,stmt.break,stmt.continue,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchContinueInLoop.whileContinue.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchContinueInLoop#whileContinue(I)I" _root_.tricky.SwitchContinueInLoop.whileContinue [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
