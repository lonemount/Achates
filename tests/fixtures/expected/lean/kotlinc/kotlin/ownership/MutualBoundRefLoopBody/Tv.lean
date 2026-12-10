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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I" "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I" "ownership.MutualBoundRefLoopBodyKt#entry([III)I" "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_active_leaf "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0" ["ownership.MutualBoundRefLoopBodyKt#entry([III)I", "ownership.MutualBoundRefLoopBodyKt#run([III)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#entry([III)I:0") "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_active_leaf "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0" ["ownership.MutualBoundRefLoopBodyKt#run([III)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBodyKt#run([III)I:0") "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBodyKt.run.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.entry

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.run

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBodyKt#run([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.run _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBodyKt#run([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.run _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.MutualBoundRefLoopBodyKt#run([III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,op.icmpne,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.MutualBoundRefLoopBodyKt.run.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#run([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.run [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBodyKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.entry _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBodyKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.entry _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.MutualBoundRefLoopBodyKt#entry([III)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.MutualBoundRefLoopBodyKt.entry.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundRefLoopBodyKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBodyKt.entry [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
