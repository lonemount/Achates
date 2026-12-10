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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_active_leaf "active:tricky.DoWhileContinue#continueAtBottom(I)I:0" ["tricky.DoWhileContinue#continueAtBottom(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0") "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I" (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I" (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0") "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#continueAtBottom(I)I:0") "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_active_leaf "active:tricky.DoWhileContinue#skipMod(I)I:0" ["tricky.DoWhileContinue#skipMod(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0") "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I" (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I" (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0") "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipMod(I)I:0") "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_active_leaf "active:tricky.DoWhileContinue#skipOdd(I)I:0" ["tricky.DoWhileContinue#skipOdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0") "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I" (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I" (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0") "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipOdd(I)I:0") "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_active_leaf "active:tricky.DoWhileContinue#skipThenBreak(II)I:0" ["tricky.DoWhileContinue#skipThenBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0") "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I" (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I" (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0") "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinue#skipThenBreak(II)I:0") "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.continueAtBottom.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipMod.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipOdd.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinue.skipThenBreak.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I" _root_.tricky.DoWhileContinue.continueAtBottom

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I" _root_.tricky.DoWhileContinue.skipMod

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I" _root_.tricky.DoWhileContinue.skipOdd

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I" _root_.tricky.DoWhileContinue.skipThenBreak

-- tv-method: "tricky.DoWhileContinue#continueAtBottom(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinue.continueAtBottom.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinue#continueAtBottom(I)I" _root_.tricky.DoWhileContinue.continueAtBottom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileContinue#skipMod(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinue.skipMod.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinue#skipMod(I)I" _root_.tricky.DoWhileContinue.skipMod [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileContinue#skipOdd(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinue.skipOdd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinue#skipOdd(I)I" _root_.tricky.DoWhileContinue.skipOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileContinue#skipThenBreak(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinue.skipThenBreak.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinue#skipThenBreak(II)I" _root_.tricky.DoWhileContinue.skipThenBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
