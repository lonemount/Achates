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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Multi#bools(I)[[Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Multi#cell3([[[IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Multi#cube(III)[[[I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Multi#set3([[[IIIII)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Multi#sumRows([[I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#bools(I)[[Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#cell3([[[IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#cube(III)[[[I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#set3([[[IIIII)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#sumRows([[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Multi#bools(I)[[Z"

achates_tv_active_leaf "active:review.Multi#bools(I)[[Z:0" ["review.Multi#bools(I)[[Z"]

achates_tv_order_key (achates_tv_active% "active:review.Multi#bools(I)[[Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Multi#bools(I)[[Z:0") "review.Multi#bools(I)[[Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Multi#bools(I)[[Z") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Multi#bools(I)[[Z" (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Multi#bools(I)[[Z" (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_reads _root_.Ir.doc "review.Multi#bools(I)[[Z"

achates_tv_empty_reads _root_.Ir.doc "review.Multi#bools(I)[[Z"

achates_tv_route_record _root_.Ir.doc "review.Multi#bools(I)[[Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0") "review.Multi#bools(I)[[Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#bools(I)[[Z:0") "review.Multi#bools(I)[[Z"

achates_tv_words _root_.Ir.doc "review.Multi#bools(I)[[Z"

achates_tv_activation_root _root_.Ir.doc "review.Multi#cell3([[[IIII)I"

achates_tv_active_leaf "active:review.Multi#cell3([[[IIII)I:0" ["review.Multi#cell3([[[IIII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0") "review.Multi#cell3([[[IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Multi#cell3([[[IIII)I") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Multi#cell3([[[IIII)I" (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Multi#cell3([[[IIII)I" (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_reads _root_.Ir.doc "review.Multi#cell3([[[IIII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Multi#cell3([[[IIII)I"

achates_tv_route_record _root_.Ir.doc "review.Multi#cell3([[[IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0") "review.Multi#cell3([[[IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cell3([[[IIII)I:0") "review.Multi#cell3([[[IIII)I"

achates_tv_words _root_.Ir.doc "review.Multi#cell3([[[IIII)I"

achates_tv_activation_root _root_.Ir.doc "review.Multi#cube(III)[[[I"

achates_tv_active_leaf "active:review.Multi#cube(III)[[[I:0" ["review.Multi#cube(III)[[[I"]

achates_tv_order_key (achates_tv_active% "active:review.Multi#cube(III)[[[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Multi#cube(III)[[[I:0") "review.Multi#cube(III)[[[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Multi#cube(III)[[[I") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Multi#cube(III)[[[I" (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Multi#cube(III)[[[I" (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_reads _root_.Ir.doc "review.Multi#cube(III)[[[I"

achates_tv_empty_reads _root_.Ir.doc "review.Multi#cube(III)[[[I"

achates_tv_route_record _root_.Ir.doc "review.Multi#cube(III)[[[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0") "review.Multi#cube(III)[[[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#cube(III)[[[I:0") "review.Multi#cube(III)[[[I"

achates_tv_words _root_.Ir.doc "review.Multi#cube(III)[[[I"

achates_tv_activation_root _root_.Ir.doc "review.Multi#set3([[[IIIII)V"

achates_tv_active_leaf "active:review.Multi#set3([[[IIIII)V:0" ["review.Multi#set3([[[IIIII)V"]

achates_tv_order_key (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0") "review.Multi#set3([[[IIIII)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Multi#set3([[[IIIII)V") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Multi#set3([[[IIIII)V" (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Multi#set3([[[IIIII)V" (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_reads _root_.Ir.doc "review.Multi#set3([[[IIIII)V"

achates_tv_empty_reads _root_.Ir.doc "review.Multi#set3([[[IIIII)V"

achates_tv_route_record _root_.Ir.doc "review.Multi#set3([[[IIIII)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0") "review.Multi#set3([[[IIIII)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#set3([[[IIIII)V:0") "review.Multi#set3([[[IIIII)V"

achates_tv_words _root_.Ir.doc "review.Multi#set3([[[IIIII)V"

achates_tv_activation_root _root_.Ir.doc "review.Multi#sumRows([[I)I"

achates_tv_active_leaf "active:review.Multi#sumRows([[I)I:0" ["review.Multi#sumRows([[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Multi#sumRows([[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Multi#sumRows([[I)I:0") "review.Multi#sumRows([[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Multi#sumRows([[I)I") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Multi#sumRows([[I)I" (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Multi#sumRows([[I)I" (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Multi#sumRows([[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Multi#sumRows([[I)I"

achates_tv_route_record _root_.Ir.doc "review.Multi#sumRows([[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0") "review.Multi#sumRows([[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Multi#sumRows([[I)I:0") "review.Multi#sumRows([[I)I"

achates_tv_words _root_.Ir.doc "review.Multi#sumRows([[I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Multi.sumRows.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Multi.sumRows.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Multi.sumRows.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Multi.sumRows.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Multi.sumRows.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Multi.sumRows.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Multi#bools(I)[[Z" _root_.review.Multi.bools

achates_tv_scalar_entry _root_.Ir.doc "review.Multi#cell3([[[IIII)I" _root_.review.Multi.cell3

achates_tv_scalar_entry _root_.Ir.doc "review.Multi#cube(III)[[[I" _root_.review.Multi.cube

achates_tv_scalar_entry _root_.Ir.doc "review.Multi#set3([[[IIIII)V" _root_.review.Multi.set3

achates_tv_scalar_entry _root_.Ir.doc "review.Multi#sumRows([[I)I" _root_.review.Multi.sumRows

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#bools(I)[[Z" _root_.review.Multi.bools _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#bools(I)[[Z" _root_.review.Multi.bools _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Multi#bools(I)[[Z"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.Z,type.arr
-- tv-covered: yes
theorem review.Multi.bools.tv : _root_.Sem.tv _root_.Ir.doc "review.Multi#bools(I)[[Z" _root_.review.Multi.bools [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#cell3([[[IIII)I" _root_.review.Multi.cell3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#cell3([[[IIII)I" _root_.review.Multi.cell3 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Multi#cell3([[[IIII)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Multi.cell3.tv : _root_.Sem.tv _root_.Ir.doc "review.Multi#cell3([[[IIII)I" _root_.review.Multi.cell3 [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#cube(III)[[[I" _root_.review.Multi.cube _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#cube(III)[[[I" _root_.review.Multi.cube _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Multi#cube(III)[[[I"
-- tv-kinds: expr.const,expr.load,expr.multianewarray,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr
-- tv-covered: yes
theorem review.Multi.cube.tv : _root_.Sem.tv _root_.Ir.doc "review.Multi#cube(III)[[[I" _root_.review.Multi.cube [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#set3([[[IIIII)V" _root_.review.Multi.set3 _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#set3([[[IIIII)V" _root_.review.Multi.set3 _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Multi#set3([[[IIIII)V"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Multi.set3.tv : _root_.Sem.tv _root_.Ir.doc "review.Multi#set3([[[IIIII)V" _root_.review.Multi.set3 [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#sumRows([[I)I" _root_.review.Multi.sumRows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Multi#sumRows([[I)I" _root_.review.Multi.sumRows _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Multi#sumRows([[I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Multi.sumRows.tv : _root_.Sem.tv _root_.Ir.doc "review.Multi#sumRows([[I)I" _root_.review.Multi.sumRows [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
