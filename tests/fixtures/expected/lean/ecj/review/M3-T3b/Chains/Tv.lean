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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Chains#chainInLoop([[[II)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Chains#contOuterMoves([[III)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Chains#hoistedFresh([[III)[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#chainInLoop([[[II)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#contOuterMoves([[III)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#hoistedFresh([[III)[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Chains#chainInLoop([[[II)V"

achates_tv_active_leaf "active:review.Chains#chainInLoop([[[II)V:0" ["review.Chains#chainInLoop([[[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0") "review.Chains#chainInLoop([[[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Chains#chainInLoop([[[II)V") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Chains#chainInLoop([[[II)V" (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Chains#chainInLoop([[[II)V" (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Chains#chainInLoop([[[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Chains#chainInLoop([[[II)V"

achates_tv_route_record _root_.Ir.doc "review.Chains#chainInLoop([[[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0") "review.Chains#chainInLoop([[[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#chainInLoop([[[II)V:0") "review.Chains#chainInLoop([[[II)V"

achates_tv_words _root_.Ir.doc "review.Chains#chainInLoop([[[II)V"

achates_tv_activation_root _root_.Ir.doc "review.Chains#contOuterMoves([[III)V"

achates_tv_active_leaf "active:review.Chains#contOuterMoves([[III)V:0" ["review.Chains#contOuterMoves([[III)V"]

achates_tv_order_key (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0") "review.Chains#contOuterMoves([[III)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Chains#contOuterMoves([[III)V") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Chains#contOuterMoves([[III)V" (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Chains#contOuterMoves([[III)V" (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_reads _root_.Ir.doc "review.Chains#contOuterMoves([[III)V"

achates_tv_empty_reads _root_.Ir.doc "review.Chains#contOuterMoves([[III)V"

achates_tv_route_record _root_.Ir.doc "review.Chains#contOuterMoves([[III)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0") "review.Chains#contOuterMoves([[III)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#contOuterMoves([[III)V:0") "review.Chains#contOuterMoves([[III)V"

achates_tv_words _root_.Ir.doc "review.Chains#contOuterMoves([[III)V"

achates_tv_activation_root _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I"

achates_tv_active_leaf "active:review.Chains#hoistedFresh([[III)[I:0" ["review.Chains#hoistedFresh([[III)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0") "review.Chains#hoistedFresh([[III)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I" (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I" (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_reads _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I"

achates_tv_route_record _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0") "review.Chains#hoistedFresh([[III)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#hoistedFresh([[III)[I:0") "review.Chains#hoistedFresh([[III)[I"

achates_tv_words _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I"

achates_tv_activation_root _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_active_leaf "active:review.Chains#rowFollowsInLoop([[[II)V:0" ["review.Chains#rowFollowsInLoop([[[II)V"]

achates_tv_order_key (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0") "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V" (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V" (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_reads _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_empty_reads _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_route_record _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0") "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Chains#rowFollowsInLoop([[[II)V:0") "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_words _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.chainInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Chains.chainInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.chainInLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Chains.contOuterMoves.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.contOuterMoves.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.hoistedFresh.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Chains.hoistedFresh.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.hoistedFresh.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.hoistedFresh.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Chains.hoistedFresh.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.hoistedFresh.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.rowFollowsInLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Chains.rowFollowsInLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Chains.rowFollowsInLoop.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Chains#chainInLoop([[[II)V" _root_.review.Chains.chainInLoop

achates_tv_scalar_entry _root_.Ir.doc "review.Chains#contOuterMoves([[III)V" _root_.review.Chains.contOuterMoves

achates_tv_scalar_entry _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I" _root_.review.Chains.hoistedFresh

achates_tv_scalar_entry _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V" _root_.review.Chains.rowFollowsInLoop

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#chainInLoop([[[II)V" _root_.review.Chains.chainInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#chainInLoop([[[II)V" _root_.review.Chains.chainInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Chains#chainInLoop([[[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.multianewarray,expr.newarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Chains.chainInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Chains#chainInLoop([[[II)V" _root_.review.Chains.chainInLoop [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#contOuterMoves([[III)V" _root_.review.Chains.contOuterMoves _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#contOuterMoves([[III)V" _root_.review.Chains.contOuterMoves _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Chains#contOuterMoves([[III)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Chains.contOuterMoves.tv : _root_.Sem.tv _root_.Ir.doc "review.Chains#contOuterMoves([[III)V" _root_.review.Chains.contOuterMoves [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#hoistedFresh([[III)[I" _root_.review.Chains.hoistedFresh _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#hoistedFresh([[III)[I" _root_.review.Chains.hoistedFresh _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Chains#hoistedFresh([[III)[I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpeq,op.icmpge,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Chains.hoistedFresh.tv : _root_.Sem.tv _root_.Ir.doc "review.Chains#hoistedFresh([[III)[I" _root_.review.Chains.hoistedFresh [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#rowFollowsInLoop([[[II)V" _root_.review.Chains.rowFollowsInLoop _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Chains#rowFollowsInLoop([[[II)V" _root_.review.Chains.rowFollowsInLoop _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Chains#rowFollowsInLoop([[[II)V"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Chains.rowFollowsInLoop.tv : _root_.Sem.tv _root_.Ir.doc "review.Chains#rowFollowsInLoop([[[II)V" _root_.review.Chains.rowFollowsInLoop [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
