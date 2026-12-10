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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_activation_edge _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_activation_reach _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_active_leaf "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0" ["ownership.MutualBoundRefLoopBeforeKt#entry([III)I", "ownership.MutualBoundRefLoopBeforeKt#run([III)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") 0

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") 0 2

achates_tv_order (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_route_record _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#entry([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"

achates_tv_activation_root _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_active_leaf "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0" ["ownership.MutualBoundRefLoopBeforeKt#run([III)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I" (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.MutualBoundRefLoopBeforeKt#run([III)I:0") "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_words _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBeforeKt.run.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.MutualBoundRefLoopBeforeKt.run.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.MutualBoundRefLoopBeforeKt.run.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.entry

achates_tv_scalar_entry _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.run

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBeforeKt#run([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.run _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBeforeKt#run([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.run _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.MutualBoundRefLoopBeforeKt#run([III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,op.icmpge,op.icmple,op.isub,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.MutualBoundRefLoopBeforeKt.run.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#run([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.run [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.entry _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.entry _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.MutualBoundRefLoopBeforeKt#entry([III)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.check.nonnull,stmt.return,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.MutualBoundRefLoopBeforeKt.entry.tv : _root_.Sem.tv _root_.Ir.doc "ownership.MutualBoundRefLoopBeforeKt#entry([III)I" _root_.ownership.MutualBoundRefLoopBeforeKt.entry [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
