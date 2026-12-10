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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_active_leaf "active:ownership.OwnParamReadOnlyKt#sum([I)I:0" ["ownership.OwnParamReadOnlyKt#sum([I)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0") "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I" (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I" (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0") "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sum([I)I:0") "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_words _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_active_leaf "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0" ["ownership.OwnParamReadOnlyKt#sumLong([J)J"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0") "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J" (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J" (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0") "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumLong([J)J:0") "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_words _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J"

achates_tv_activation_root _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_active_leaf "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0" ["ownership.OwnParamReadOnlyKt#sumRows([[II)I"]

achates_tv_order_key (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0") "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I" (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I" (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_reads _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_empty_reads _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_route_record _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0") "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:ownership.OwnParamReadOnlyKt#sumRows([[II)I:0") "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_words _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sum.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnParamReadOnlyKt.sum.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sum.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sumLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnParamReadOnlyKt.sumLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sumLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sumRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnParamReadOnlyKt.sumRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sumRows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sumRows.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.ownership.OwnParamReadOnlyKt.sumRows.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.ownership.OwnParamReadOnlyKt.sumRows.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I" _root_.ownership.OwnParamReadOnlyKt.sum

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J" _root_.ownership.OwnParamReadOnlyKt.sumLong

achates_tv_scalar_entry _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I" _root_.ownership.OwnParamReadOnlyKt.sumRows

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sum([I)I" _root_.ownership.OwnParamReadOnlyKt.sum _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sum([I)I" _root_.ownership.OwnParamReadOnlyKt.sum _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamReadOnlyKt#sum([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnParamReadOnlyKt.sum.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sum([I)I" _root_.ownership.OwnParamReadOnlyKt.sum [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sumLong([J)J" _root_.ownership.OwnParamReadOnlyKt.sumLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sumLong([J)J" _root_.ownership.OwnParamReadOnlyKt.sumLong _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamReadOnlyKt#sumLong([J)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem ownership.OwnParamReadOnlyKt.sumLong.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumLong([J)J" _root_.ownership.OwnParamReadOnlyKt.sumLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sumRows([[II)I" _root_.ownership.OwnParamReadOnlyKt.sumRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "ownership.OwnParamReadOnlyKt#sumRows([[II)I" _root_.ownership.OwnParamReadOnlyKt.sumRows _root_.Sem.Tv.Direction.backward

-- tv-method: "ownership.OwnParamReadOnlyKt#sumRows([[II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem ownership.OwnParamReadOnlyKt.sumRows.tv : _root_.Sem.tv _root_.Ir.doc "ownership.OwnParamReadOnlyKt#sumRows([[II)I" _root_.ownership.OwnParamReadOnlyKt.sumRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
