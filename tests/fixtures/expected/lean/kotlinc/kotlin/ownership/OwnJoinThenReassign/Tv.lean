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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_active_leaf "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0" ["ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V" (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V" (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V:0") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_words _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_active_leaf "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0" ["ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I" (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I" (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I:0") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_words _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V" _root_.ownership.OwnJoinThenReassignKt.rejoined

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I" _root_.ownership.OwnJoinThenReassignKt.unusedJoin

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V" _root_.ownership.OwnJoinThenReassignKt.rejoined _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V" _root_.ownership.OwnJoinThenReassignKt.rejoined _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.I,type.V,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem ownership.OwnJoinThenReassignKt.rejoined.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJoinThenReassignKt#rejoined([I[IZ)V" _root_.ownership.OwnJoinThenReassignKt.rejoined [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I" _root_.ownership.OwnJoinThenReassignKt.unusedJoin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I" _root_.ownership.OwnJoinThenReassignKt.unusedJoin _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.ofBool,place.local,stmt.assign,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.Z,type.arr
-- tv-covered: yes
theorem ownership.OwnJoinThenReassignKt.unusedJoin.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnJoinThenReassignKt#unusedJoin([I[IZ)I" _root_.ownership.OwnJoinThenReassignKt.unusedJoin [] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), (.inRange 2), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
