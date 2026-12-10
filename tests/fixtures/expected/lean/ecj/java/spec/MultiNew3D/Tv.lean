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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNew3D#cells(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNew3D#corner(III)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#cells(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#corner(III)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNew3D#cells(III)I"

achates_tv_active_leaf "active:spec.MultiNew3D#cells(III)I:0" ["spec.MultiNew3D#cells(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0") "spec.MultiNew3D#cells(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNew3D#cells(III)I") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNew3D#cells(III)I" (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNew3D#cells(III)I" (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNew3D#cells(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNew3D#cells(III)I"

achates_tv_route_record _root_.Ir.doc "spec.MultiNew3D#cells(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0") "spec.MultiNew3D#cells(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#cells(III)I:0") "spec.MultiNew3D#cells(III)I"

achates_tv_words _root_.Ir.doc "spec.MultiNew3D#cells(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNew3D#corner(III)J"

achates_tv_active_leaf "active:spec.MultiNew3D#corner(III)J:0" ["spec.MultiNew3D#corner(III)J"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0") "spec.MultiNew3D#corner(III)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNew3D#corner(III)J") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNew3D#corner(III)J" (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNew3D#corner(III)J" (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNew3D#corner(III)J"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNew3D#corner(III)J"

achates_tv_route_record _root_.Ir.doc "spec.MultiNew3D#corner(III)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0") "spec.MultiNew3D#corner(III)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#corner(III)J:0") "spec.MultiNew3D#corner(III)J"

achates_tv_words _root_.Ir.doc "spec.MultiNew3D#corner(III)J"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_active_leaf "active:spec.MultiNew3D#makeByte(III)[[[B:0" ["spec.MultiNew3D#makeByte(III)[[[B"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0") "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B" (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B" (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_route_record _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0") "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeByte(III)[[[B:0") "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_words _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_active_leaf "active:spec.MultiNew3D#makeLong(III)[[[J:0" ["spec.MultiNew3D#makeLong(III)[[[J"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0") "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J" (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J" (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_route_record _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0") "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNew3D#makeLong(III)[[[J:0") "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_words _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.cells.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.MultiNew3D.cells.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.cells.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.cells.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.MultiNew3D.cells.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.cells.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.corner.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.MultiNew3D.corner.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.corner.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.corner.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.MultiNew3D.corner.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.corner.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.corner.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.MultiNew3D.corner.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.MultiNew3D.corner.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNew3D#cells(III)I" _root_.spec.MultiNew3D.cells

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNew3D#corner(III)J" _root_.spec.MultiNew3D.corner

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B" _root_.spec.MultiNew3D.makeByte

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J" _root_.spec.MultiNew3D.makeLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#cells(III)I" _root_.spec.MultiNew3D.cells _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#cells(III)I" _root_.spec.MultiNew3D.cells _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNew3D#cells(III)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.MultiNew3D.cells.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNew3D#cells(III)I" _root_.spec.MultiNew3D.cells [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#corner(III)J" _root_.spec.MultiNew3D.corner _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#corner(III)J" _root_.spec.MultiNew3D.corner _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNew3D#corner(III)J"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpge,op.icmpgt,op.isub,op.ladd,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.MultiNew3D.corner.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNew3D#corner(III)J" _root_.spec.MultiNew3D.corner [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#makeByte(III)[[[B" _root_.spec.MultiNew3D.makeByte _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#makeByte(III)[[[B" _root_.spec.MultiNew3D.makeByte _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNew3D#makeByte(III)[[[B"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem spec.MultiNew3D.makeByte.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNew3D#makeByte(III)[[[B" _root_.spec.MultiNew3D.makeByte [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#makeLong(III)[[[J" _root_.spec.MultiNew3D.makeLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNew3D#makeLong(III)[[[J" _root_.spec.MultiNew3D.makeLong _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNew3D#makeLong(III)[[[J"
-- tv-kinds: expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.MultiNew3D.makeLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNew3D#makeLong(III)[[[J" _root_.spec.MultiNew3D.makeLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
