import AchatesProof
import Ir
import Funs

set_option maxRecDepth 16384
-- Translation validation, stage 4 (design m12-t1 sections 7 and 9).
-- Each record has a Lean string method id, sorted construct kinds, and coverage.

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 0

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 1

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "fuel.FuelPkg#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "fuel.FuelPkg#loopy(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "fuel.FuelPkg#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "fuel.FuelPkg#loopy(I)I"

achates_tv_activation_root _root_.Ir.doc "fuel.FuelPkg#f(I)I"

achates_tv_active_leaf "active:fuel.FuelPkg#f(I)I:0" ["fuel.FuelPkg#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0") "fuel.FuelPkg#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "fuel.FuelPkg#f(I)I") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "fuel.FuelPkg#f(I)I" (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "fuel.FuelPkg#f(I)I" (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_reads _root_.Ir.doc "fuel.FuelPkg#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "fuel.FuelPkg#f(I)I"

achates_tv_route_record _root_.Ir.doc "fuel.FuelPkg#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0") "fuel.FuelPkg#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#f(I)I:0") "fuel.FuelPkg#f(I)I"

achates_tv_words _root_.Ir.doc "fuel.FuelPkg#f(I)I"

achates_tv_activation_root _root_.Ir.doc "fuel.FuelPkg#loopy(I)I"

achates_tv_activation_edge _root_.Ir.doc "fuel.FuelPkg#loopy(I)I" "fuel.FuelPkg#f(I)I"

achates_tv_activation_reach _root_.Ir.doc "fuel.FuelPkg#loopy(I)I" "fuel.FuelPkg#loopy(I)I" "fuel.FuelPkg#f(I)I"

achates_tv_active_leaf "active:fuel.FuelPkg#loopy(I)I:0" ["fuel.FuelPkg#f(I)I", "fuel.FuelPkg#loopy(I)I"]

achates_tv_order_key (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") "fuel.FuelPkg#f(I)I"

achates_tv_reached_member (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") "fuel.FuelPkg#loopy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "fuel.FuelPkg#f(I)I") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "fuel.FuelPkg#loopy(I)I") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "fuel.FuelPkg#loopy(I)I" (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "fuel.FuelPkg#loopy(I)I" (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_reads _root_.Ir.doc "fuel.FuelPkg#loopy(I)I"

achates_tv_empty_reads _root_.Ir.doc "fuel.FuelPkg#loopy(I)I"

achates_tv_route_record _root_.Ir.doc "fuel.FuelPkg#loopy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") "fuel.FuelPkg#f(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") "fuel.FuelPkg#loopy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:fuel.FuelPkg#loopy(I)I:0") "fuel.FuelPkg#loopy(I)I"

achates_tv_words _root_.Ir.doc "fuel.FuelPkg#loopy(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.loopy.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.f "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.fuel.FuelPkg.f
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.fuel.FuelPkg.f

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.fuel.FuelPkg.f "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "fuel.FuelPkg#f(I)I" _root_.fuel.FuelPkg.f

achates_tv_scalar_entry _root_.Ir.doc "fuel.FuelPkg#loopy(I)I" _root_.fuel.FuelPkg.loopy

-- tv-method: "fuel.FuelPkg#f(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem fuel.FuelPkg.f.tv : _root_.Sem.tv _root_.Ir.doc "fuel.FuelPkg#f(I)I" _root_.fuel.FuelPkg.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "fuel.FuelPkg#loopy(I)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpne,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem fuel.FuelPkg.loopy.tv : _root_.Sem.tv _root_.Ir.doc "fuel.FuelPkg#loopy(I)I" _root_.fuel.FuelPkg.loopy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
