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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_active_leaf "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0" ["tricky.DoWhileContinueKt#continueAtBottom(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0") "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0") "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#continueAtBottom(I)I:0") "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_active_leaf "active:tricky.DoWhileContinueKt#skipMod(I)I:0" ["tricky.DoWhileContinueKt#skipMod(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0") "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0") "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipMod(I)I:0") "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_active_leaf "active:tricky.DoWhileContinueKt#skipOdd(I)I:0" ["tricky.DoWhileContinueKt#skipOdd(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0") "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0") "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipOdd(I)I:0") "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_active_leaf "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0" ["tricky.DoWhileContinueKt#skipThenBreak(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0") "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I" (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0") "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.DoWhileContinueKt#skipThenBreak(II)I:0") "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_words _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.continueAtBottom.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipMod.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipOdd.loop0 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.DoWhileContinueKt.skipThenBreak.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I" _root_.tricky.DoWhileContinueKt.continueAtBottom

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I" _root_.tricky.DoWhileContinueKt.skipMod

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I" _root_.tricky.DoWhileContinueKt.skipOdd

achates_tv_scalar_entry _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I" _root_.tricky.DoWhileContinueKt.skipThenBreak

-- tv-method: "tricky.DoWhileContinueKt#continueAtBottom(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinueKt.continueAtBottom.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinueKt#continueAtBottom(I)I" _root_.tricky.DoWhileContinueKt.continueAtBottom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileContinueKt#skipMod(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinueKt.skipMod.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinueKt#skipMod(I)I" _root_.tricky.DoWhileContinueKt.skipMod [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileContinueKt#skipOdd(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinueKt.skipOdd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinueKt#skipOdd(I)I" _root_.tricky.DoWhileContinueKt.skipOdd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.DoWhileContinueKt#skipThenBreak(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.DoWhileContinueKt.skipThenBreak.tv : _root_.Sem.tv _root_.Ir.doc "tricky.DoWhileContinueKt#skipThenBreak(II)I" _root_.tricky.DoWhileContinueKt.skipThenBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
