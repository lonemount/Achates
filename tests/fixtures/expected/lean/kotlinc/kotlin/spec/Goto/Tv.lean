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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.GotoKt#backEdge(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.GotoKt#breakOut(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.GotoKt#jumpOverChain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.GotoKt#longLoop(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.GotoKt#nestedGoto(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.GotoKt#skipElse(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.GotoKt#backEdge(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.GotoKt#breakOut(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.GotoKt#jumpOverChain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.GotoKt#longLoop(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.GotoKt#nestedGoto(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.GotoKt#skipElse(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.GotoKt#backEdge(I)I"

achates_tv_active_leaf "active:spec.GotoKt#backEdge(I)I:0" ["spec.GotoKt#backEdge(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0") "spec.GotoKt#backEdge(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.GotoKt#backEdge(I)I") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.GotoKt#backEdge(I)I" (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.GotoKt#backEdge(I)I" (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.GotoKt#backEdge(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.GotoKt#backEdge(I)I"

achates_tv_route_record _root_.Ir.doc "spec.GotoKt#backEdge(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0") "spec.GotoKt#backEdge(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#backEdge(I)I:0") "spec.GotoKt#backEdge(I)I"

achates_tv_words _root_.Ir.doc "spec.GotoKt#backEdge(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.GotoKt#breakOut(I)I"

achates_tv_active_leaf "active:spec.GotoKt#breakOut(I)I:0" ["spec.GotoKt#breakOut(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0") "spec.GotoKt#breakOut(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.GotoKt#breakOut(I)I") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.GotoKt#breakOut(I)I" (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.GotoKt#breakOut(I)I" (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.GotoKt#breakOut(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.GotoKt#breakOut(I)I"

achates_tv_route_record _root_.Ir.doc "spec.GotoKt#breakOut(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0") "spec.GotoKt#breakOut(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#breakOut(I)I:0") "spec.GotoKt#breakOut(I)I"

achates_tv_words _root_.Ir.doc "spec.GotoKt#breakOut(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I"

achates_tv_active_leaf "active:spec.GotoKt#jumpOverChain(I)I:0" ["spec.GotoKt#jumpOverChain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0") "spec.GotoKt#jumpOverChain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I" (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I" (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0") "spec.GotoKt#jumpOverChain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#jumpOverChain(I)I:0") "spec.GotoKt#jumpOverChain(I)I"

achates_tv_words _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.GotoKt#longLoop(I)J"

achates_tv_active_leaf "active:spec.GotoKt#longLoop(I)J:0" ["spec.GotoKt#longLoop(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0") "spec.GotoKt#longLoop(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.GotoKt#longLoop(I)J") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.GotoKt#longLoop(I)J" (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.GotoKt#longLoop(I)J" (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.GotoKt#longLoop(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.GotoKt#longLoop(I)J"

achates_tv_route_record _root_.Ir.doc "spec.GotoKt#longLoop(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0") "spec.GotoKt#longLoop(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#longLoop(I)J:0") "spec.GotoKt#longLoop(I)J"

achates_tv_words _root_.Ir.doc "spec.GotoKt#longLoop(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I"

achates_tv_active_leaf "active:spec.GotoKt#nestedGoto(II)I:0" ["spec.GotoKt#nestedGoto(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0") "spec.GotoKt#nestedGoto(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I" (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I" (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I"

achates_tv_route_record _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0") "spec.GotoKt#nestedGoto(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#nestedGoto(II)I:0") "spec.GotoKt#nestedGoto(II)I"

achates_tv_words _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.GotoKt#skipElse(I)I"

achates_tv_active_leaf "active:spec.GotoKt#skipElse(I)I:0" ["spec.GotoKt#skipElse(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0") "spec.GotoKt#skipElse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.GotoKt#skipElse(I)I") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.GotoKt#skipElse(I)I" (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.GotoKt#skipElse(I)I" (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.GotoKt#skipElse(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.GotoKt#skipElse(I)I"

achates_tv_route_record _root_.Ir.doc "spec.GotoKt#skipElse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0") "spec.GotoKt#skipElse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.GotoKt#skipElse(I)I:0") "spec.GotoKt#skipElse(I)I"

achates_tv_words _root_.Ir.doc "spec.GotoKt#skipElse(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.nestedGoto.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.backEdge.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.GotoKt.backEdge.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.backEdge.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.breakOut.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.GotoKt.breakOut.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.breakOut.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.longLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.GotoKt.longLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.GotoKt.longLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.GotoKt#backEdge(I)I" _root_.spec.GotoKt.backEdge

achates_tv_scalar_entry _root_.Ir.doc "spec.GotoKt#breakOut(I)I" _root_.spec.GotoKt.breakOut

achates_tv_scalar_entry _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I" _root_.spec.GotoKt.jumpOverChain

achates_tv_scalar_entry _root_.Ir.doc "spec.GotoKt#longLoop(I)J" _root_.spec.GotoKt.longLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I" _root_.spec.GotoKt.nestedGoto

achates_tv_scalar_entry _root_.Ir.doc "spec.GotoKt#skipElse(I)I" _root_.spec.GotoKt.skipElse

-- tv-method: "spec.GotoKt#backEdge(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.GotoKt.backEdge.tv : _root_.Sem.tv _root_.Ir.doc "spec.GotoKt#backEdge(I)I" _root_.spec.GotoKt.backEdge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.GotoKt#breakOut(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.GotoKt.breakOut.tv : _root_.Sem.tv _root_.Ir.doc "spec.GotoKt#breakOut(I)I" _root_.spec.GotoKt.breakOut [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.GotoKt#jumpOverChain(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.imul,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.GotoKt.jumpOverChain.tv : _root_.Sem.tv _root_.Ir.doc "spec.GotoKt#jumpOverChain(I)I" _root_.spec.GotoKt.jumpOverChain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.GotoKt#longLoop(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.GotoKt.longLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.GotoKt#longLoop(I)J" _root_.spec.GotoKt.longLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.GotoKt#nestedGoto(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem spec.GotoKt.nestedGoto.tv : _root_.Sem.tv _root_.Ir.doc "spec.GotoKt#nestedGoto(II)I" _root_.spec.GotoKt.nestedGoto [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.GotoKt#skipElse(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmple,op.imul,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.GotoKt.skipElse.tv : _root_.Sem.tv _root_.Ir.doc "spec.GotoKt#skipElse(I)I" _root_.spec.GotoKt.skipElse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
