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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.P#f(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.P#g(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.P#loop0(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.P#f(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.P#g(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.P#loop0(I)I"

achates_tv_activation_root _root_.Ir.doc "p.P#f(III)I"

achates_tv_active_leaf "active:p.P#f(III)I:0" ["p.P#f(III)I"]

achates_tv_order_key (achates_tv_active% "active:p.P#f(III)I:0") 0

achates_tv_order (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.P#f(III)I:0") "p.P#f(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.P#f(III)I") (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#f(III)I:0") (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_activation_included _root_.Ir.doc "p.P#f(III)I" (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.P#f(III)I" (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_reads _root_.Ir.doc "p.P#f(III)I"

achates_tv_empty_reads _root_.Ir.doc "p.P#f(III)I"

achates_tv_route_record _root_.Ir.doc "p.P#f(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#f(III)I:0") "p.P#f(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#f(III)I:0") (achates_tv_active% "active:p.P#f(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#f(III)I:0") "p.P#f(III)I"

achates_tv_words _root_.Ir.doc "p.P#f(III)I"

achates_tv_activation_root _root_.Ir.doc "p.P#g(I)I"

achates_tv_activation_edge _root_.Ir.doc "p.P#g(I)I" "p.P#loop0(I)I"

achates_tv_activation_reach _root_.Ir.doc "p.P#g(I)I" "p.P#g(I)I" "p.P#loop0(I)I"

achates_tv_active_leaf "active:p.P#g(I)I:0" ["p.P#g(I)I", "p.P#loop0(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.P#g(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:p.P#g(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:p.P#g(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.P#g(I)I:0") "p.P#g(I)I"

achates_tv_reached_member (achates_tv_active% "active:p.P#g(I)I:0") "p.P#loop0(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.P#g(I)I") (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.P#loop0(I)I") (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0") (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.P#g(I)I" (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.P#g(I)I" (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_reads _root_.Ir.doc "p.P#g(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.P#g(I)I"

achates_tv_route_record _root_.Ir.doc "p.P#g(I)I"

achates_tv_route_record _root_.Ir.doc "p.P#loop0(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0") "p.P#g(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0") "p.P#loop0(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0") (achates_tv_active% "active:p.P#g(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#g(I)I:0") "p.P#g(I)I"

achates_tv_words _root_.Ir.doc "p.P#g(I)I"

achates_tv_activation_root _root_.Ir.doc "p.P#loop0(I)I"

achates_tv_active_leaf "active:p.P#loop0(I)I:0" ["p.P#loop0(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.P#loop0(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.P#loop0(I)I:0") "p.P#loop0(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.P#loop0(I)I") (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#loop0(I)I:0") (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.P#loop0(I)I" (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.P#loop0(I)I" (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_reads _root_.Ir.doc "p.P#loop0(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.P#loop0(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#loop0(I)I:0") "p.P#loop0(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#loop0(I)I:0") (achates_tv_active% "active:p.P#loop0(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.P#loop0(I)I:0") "p.P#loop0(I)I"

achates_tv_words _root_.Ir.doc "p.P#loop0(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 2
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 3
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 3
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 4
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 3
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f 3
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f "excluded"
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f "method"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.f.loop0 "loop"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.g.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.p.P.g.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.p.P.g.loop0

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.p.P.f "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.P#f(III)I" _root_.p.P.f

achates_tv_scalar_entry _root_.Ir.doc "p.P#g(I)I" _root_.p.P.g

achates_tv_scalar_entry _root_.Ir.doc "p.P#loop0(I)I" _root_.p.P.loop0

-- tv-method: "p.P#f(III)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem p.P.f.tv : _root_.Sem.tv _root_.Ir.doc "p.P#f(III)I" _root_.p.P.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.P#loop0(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem p.P.loop0.tv : _root_.Sem.tv _root_.Ir.doc "p.P#loop0(I)I" _root_.p.P.loop0 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.P#g(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem p.P.g.tv : _root_.Sem.tv _root_.Ir.doc "p.P#g(I)I" _root_.p.P.g [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
