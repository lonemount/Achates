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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_active_leaf "active:tricky.AlgoEarlyReturn#findPair([II)I:0" ["tricky.AlgoEarlyReturn#findPair([II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0") "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0") "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#findPair([II)I:0") "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_active_leaf "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0" ["tricky.AlgoEarlyReturn#firstNeg([I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0") "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0") "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#firstNeg([I)I:0") "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_active_leaf "active:tricky.AlgoEarlyReturn#guarded(II)I:0" ["tricky.AlgoEarlyReturn#guarded(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0") "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0") "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#guarded(II)I:0") "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_active_leaf "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0" ["tricky.AlgoEarlyReturn#indexOfLong([JJ)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I" (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_route_record _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.AlgoEarlyReturn#indexOfLong([JJ)I:0") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_words _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.findPair.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoEarlyReturn.findPair.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.findPair.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.findPair.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoEarlyReturn.findPair.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.findPair.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.firstNeg.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoEarlyReturn.firstNeg.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.firstNeg.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.guarded.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoEarlyReturn.guarded.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.guarded.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.indexOfLong.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.AlgoEarlyReturn.indexOfLong.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.AlgoEarlyReturn.indexOfLong.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I" _root_.tricky.AlgoEarlyReturn.findPair

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I" _root_.tricky.AlgoEarlyReturn.firstNeg

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I" _root_.tricky.AlgoEarlyReturn.guarded

achates_tv_scalar_entry _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I" _root_.tricky.AlgoEarlyReturn.indexOfLong

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#findPair([II)I" _root_.tricky.AlgoEarlyReturn.findPair _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#findPair([II)I" _root_.tricky.AlgoEarlyReturn.findPair _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoEarlyReturn#findPair([II)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.ior,op.ishl,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoEarlyReturn.findPair.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoEarlyReturn#findPair([II)I" _root_.tricky.AlgoEarlyReturn.findPair [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#firstNeg([I)I" _root_.tricky.AlgoEarlyReturn.firstNeg _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#firstNeg([I)I" _root_.tricky.AlgoEarlyReturn.firstNeg _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoEarlyReturn#firstNeg([I)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmplt,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem tricky.AlgoEarlyReturn.firstNeg.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoEarlyReturn#firstNeg([I)I" _root_.tricky.AlgoEarlyReturn.firstNeg [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.AlgoEarlyReturn#guarded(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmple,op.imul,op.ineg,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.AlgoEarlyReturn.guarded.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoEarlyReturn#guarded(II)I" _root_.tricky.AlgoEarlyReturn.guarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I" _root_.tricky.AlgoEarlyReturn.indexOfLong _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "tricky.AlgoEarlyReturn#indexOfLong([JJ)I" _root_.tricky.AlgoEarlyReturn.indexOfLong _root_.Sem.Tv.Direction.backward

-- tv-method: "tricky.AlgoEarlyReturn#indexOfLong([JJ)I"
-- tv-kinds: cond.cmp,expr.alen,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.lcmp,place.elem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem tricky.AlgoEarlyReturn.indexOfLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.AlgoEarlyReturn#indexOfLong([JJ)I" _root_.tricky.AlgoEarlyReturn.indexOfLong [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
