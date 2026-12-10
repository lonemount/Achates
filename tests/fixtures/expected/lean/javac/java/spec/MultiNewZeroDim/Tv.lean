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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNewZeroDim#bothZero()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#bothZero()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I"

achates_tv_active_leaf "active:spec.MultiNewZeroDim#bothZero()I:0" ["spec.MultiNewZeroDim#bothZero()I"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0") "spec.MultiNewZeroDim#bothZero()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I" (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I" (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I"

achates_tv_route_record _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0") "spec.MultiNewZeroDim#bothZero()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#bothZero()I:0") "spec.MultiNewZeroDim#bothZero()I"

achates_tv_words _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_active_leaf "active:spec.MultiNewZeroDim#negAfterZero(I)I:0" ["spec.MultiNewZeroDim#negAfterZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0") "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I" (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I" (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0") "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#negAfterZero(I)I:0") "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_words _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_active_leaf "active:spec.MultiNewZeroDim#zeroInner(I)I:0" ["spec.MultiNewZeroDim#zeroInner(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0") "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I" (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I" (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_route_record _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0") "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroInner(I)I:0") "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_words _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_active_leaf "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0" ["spec.MultiNewZeroDim#zeroMiddle(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0") "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I" (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I" (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_route_record _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0") "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroMiddle(II)I:0") "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_words _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_active_leaf "active:spec.MultiNewZeroDim#zeroOuter(I)I:0" ["spec.MultiNewZeroDim#zeroOuter(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0") "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I" (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I" (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_route_record _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0") "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.MultiNewZeroDim#zeroOuter(I)I:0") "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_words _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I" _root_.spec.MultiNewZeroDim.bothZero

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I" _root_.spec.MultiNewZeroDim.negAfterZero

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I" _root_.spec.MultiNewZeroDim.zeroInner

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I" _root_.spec.MultiNewZeroDim.zeroMiddle

achates_tv_scalar_entry _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I" _root_.spec.MultiNewZeroDim.zeroOuter

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#bothZero()I" _root_.spec.MultiNewZeroDim.bothZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#bothZero()I" _root_.spec.MultiNewZeroDim.bothZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNewZeroDim#bothZero()I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.MultiNewZeroDim.bothZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNewZeroDim#bothZero()I" _root_.spec.MultiNewZeroDim.bothZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#negAfterZero(I)I" _root_.spec.MultiNewZeroDim.negAfterZero _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#negAfterZero(I)I" _root_.spec.MultiNewZeroDim.negAfterZero _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNewZeroDim#negAfterZero(I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.MultiNewZeroDim.negAfterZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNewZeroDim#negAfterZero(I)I" _root_.spec.MultiNewZeroDim.negAfterZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroInner(I)I" _root_.spec.MultiNewZeroDim.zeroInner _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroInner(I)I" _root_.spec.MultiNewZeroDim.zeroInner _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNewZeroDim#zeroInner(I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.MultiNewZeroDim.zeroInner.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNewZeroDim#zeroInner(I)I" _root_.spec.MultiNewZeroDim.zeroInner [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroMiddle(II)I" _root_.spec.MultiNewZeroDim.zeroMiddle _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroMiddle(II)I" _root_.spec.MultiNewZeroDim.zeroMiddle _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNewZeroDim#zeroMiddle(II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.icmpne,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem spec.MultiNewZeroDim.zeroMiddle.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNewZeroDim#zeroMiddle(II)I" _root_.spec.MultiNewZeroDim.zeroMiddle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroOuter(I)I" _root_.spec.MultiNewZeroDim.zeroOuter _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "spec.MultiNewZeroDim#zeroOuter(I)I" _root_.spec.MultiNewZeroDim.zeroOuter _root_.Sem.Tv.Direction.backward

-- tv-method: "spec.MultiNewZeroDim#zeroOuter(I)I"
-- tv-kinds: expr.alen,expr.const,expr.load,expr.multianewarray,place.local,stmt.assign,stmt.check.newsize,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem spec.MultiNewZeroDim.zeroOuter.tv : _root_.Sem.tv _root_.Ir.doc "spec.MultiNewZeroDim#zeroOuter(I)I" _root_.spec.MultiNewZeroDim.zeroOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
