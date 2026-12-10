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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#flips(ZI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#longTernary(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#nestedTernary(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#shortCircuit(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#stackName(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#flips(ZI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#longTernary(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#nestedTernary(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#shortCircuit(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#stackName(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#flips(ZI)I"

achates_tv_active_leaf "active:review.Names#flips(ZI)I:0" ["review.Names#flips(ZI)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#flips(ZI)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#flips(ZI)I:0") "review.Names#flips(ZI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#flips(ZI)I") (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#flips(ZI)I:0") (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#flips(ZI)I" (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#flips(ZI)I" (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#flips(ZI)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#flips(ZI)I"

achates_tv_route_record _root_.Ir.doc "review.Names#flips(ZI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#flips(ZI)I:0") "review.Names#flips(ZI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#flips(ZI)I:0") (achates_tv_active% "active:review.Names#flips(ZI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#flips(ZI)I:0") "review.Names#flips(ZI)I"

achates_tv_words _root_.Ir.doc "review.Names#flips(ZI)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#longTernary(JI)J"

achates_tv_active_leaf "active:review.Names#longTernary(JI)J:0" ["review.Names#longTernary(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Names#longTernary(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#longTernary(JI)J:0") "review.Names#longTernary(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#longTernary(JI)J") (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#longTernary(JI)J:0") (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#longTernary(JI)J" (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#longTernary(JI)J" (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.Names#longTernary(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Names#longTernary(JI)J"

achates_tv_route_record _root_.Ir.doc "review.Names#longTernary(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#longTernary(JI)J:0") "review.Names#longTernary(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#longTernary(JI)J:0") (achates_tv_active% "active:review.Names#longTernary(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#longTernary(JI)J:0") "review.Names#longTernary(JI)J"

achates_tv_words _root_.Ir.doc "review.Names#longTernary(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.Names#nestedTernary(III)I"

achates_tv_active_leaf "active:review.Names#nestedTernary(III)I:0" ["review.Names#nestedTernary(III)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#nestedTernary(III)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#nestedTernary(III)I:0") "review.Names#nestedTernary(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#nestedTernary(III)I") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#nestedTernary(III)I" (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#nestedTernary(III)I" (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#nestedTernary(III)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#nestedTernary(III)I"

achates_tv_route_record _root_.Ir.doc "review.Names#nestedTernary(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0") "review.Names#nestedTernary(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#nestedTernary(III)I:0") "review.Names#nestedTernary(III)I"

achates_tv_words _root_.Ir.doc "review.Names#nestedTernary(III)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#shortCircuit(II)I"

achates_tv_active_leaf "active:review.Names#shortCircuit(II)I:0" ["review.Names#shortCircuit(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#shortCircuit(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#shortCircuit(II)I:0") "review.Names#shortCircuit(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#shortCircuit(II)I") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#shortCircuit(II)I" (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#shortCircuit(II)I" (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#shortCircuit(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#shortCircuit(II)I"

achates_tv_route_record _root_.Ir.doc "review.Names#shortCircuit(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0") "review.Names#shortCircuit(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#shortCircuit(II)I:0") "review.Names#shortCircuit(II)I"

achates_tv_words _root_.Ir.doc "review.Names#shortCircuit(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#stackName(II)I"

achates_tv_active_leaf "active:review.Names#stackName(II)I:0" ["review.Names#stackName(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#stackName(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#stackName(II)I:0") "review.Names#stackName(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#stackName(II)I") (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#stackName(II)I:0") (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#stackName(II)I" (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#stackName(II)I" (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#stackName(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#stackName(II)I"

achates_tv_route_record _root_.Ir.doc "review.Names#stackName(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#stackName(II)I:0") "review.Names#stackName(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#stackName(II)I:0") (achates_tv_active% "active:review.Names#stackName(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#stackName(II)I:0") "review.Names#stackName(II)I"

achates_tv_words _root_.Ir.doc "review.Names#stackName(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.flips.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Names#flips(ZI)I" _root_.review.Names.flips

achates_tv_scalar_entry _root_.Ir.doc "review.Names#longTernary(JI)J" _root_.review.Names.longTernary

achates_tv_scalar_entry _root_.Ir.doc "review.Names#nestedTernary(III)I" _root_.review.Names.nestedTernary

achates_tv_scalar_entry _root_.Ir.doc "review.Names#shortCircuit(II)I" _root_.review.Names.shortCircuit

achates_tv_scalar_entry _root_.Ir.doc "review.Names#stackName(II)I" _root_.review.Names.stackName

-- tv-method: "review.Names#flips(ZI)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmple,op.icmpne,op.ineg,op.ofBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Names.flips.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#flips(ZI)I" _root_.review.Names.flips [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Names#longTernary(JI)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.ladd,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Names.longTernary.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#longTernary(JI)J" _root_.review.Names.longTernary [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Names#nestedTernary(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Names.nestedTernary.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#nestedTernary(III)I" _root_.review.Names.nestedTernary [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Names#shortCircuit(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Names.shortCircuit.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#shortCircuit(II)I" _root_.review.Names.shortCircuit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Names#stackName(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Names.stackName.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#stackName(II)I" _root_.review.Names.stackName [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
