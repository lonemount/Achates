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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#fuel([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#globals([I[IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#lenTaken([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#rowArrTaken([[II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#temporaries(IIIIII)[I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#fuel([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#globals([I[IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#lenTaken([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#rowArrTaken([[II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#temporaries(IIIIII)[I"

achates_tv_activation_root _root_.Ir.doc "review.Names#fuel([II)I"

achates_tv_active_leaf "active:review.Names#fuel([II)I:0" ["review.Names#fuel([II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#fuel([II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#fuel([II)I:0") "review.Names#fuel([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#fuel([II)I") (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#fuel([II)I:0") (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#fuel([II)I" (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#fuel([II)I" (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#fuel([II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#fuel([II)I"

achates_tv_route_record _root_.Ir.doc "review.Names#fuel([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#fuel([II)I:0") "review.Names#fuel([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#fuel([II)I:0") (achates_tv_active% "active:review.Names#fuel([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#fuel([II)I:0") "review.Names#fuel([II)I"

achates_tv_words _root_.Ir.doc "review.Names#fuel([II)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#globals([I[IIII)I"

achates_tv_active_leaf "active:review.Names#globals([I[IIII)I:0" ["review.Names#globals([I[IIII)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#globals([I[IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#globals([I[IIII)I:0") "review.Names#globals([I[IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#globals([I[IIII)I") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#globals([I[IIII)I" (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#globals([I[IIII)I" (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#globals([I[IIII)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#globals([I[IIII)I"

achates_tv_route_record _root_.Ir.doc "review.Names#globals([I[IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0") "review.Names#globals([I[IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#globals([I[IIII)I:0") "review.Names#globals([I[IIII)I"

achates_tv_words _root_.Ir.doc "review.Names#globals([I[IIII)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#lenTaken([I)I"

achates_tv_active_leaf "active:review.Names#lenTaken([I)I:0" ["review.Names#lenTaken([I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#lenTaken([I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#lenTaken([I)I:0") "review.Names#lenTaken([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#lenTaken([I)I") (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#lenTaken([I)I:0") (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#lenTaken([I)I" (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#lenTaken([I)I" (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#lenTaken([I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#lenTaken([I)I"

achates_tv_route_record _root_.Ir.doc "review.Names#lenTaken([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#lenTaken([I)I:0") "review.Names#lenTaken([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#lenTaken([I)I:0") (achates_tv_active% "active:review.Names#lenTaken([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#lenTaken([I)I:0") "review.Names#lenTaken([I)I"

achates_tv_words _root_.Ir.doc "review.Names#lenTaken([I)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#rowArrTaken([[II)I"

achates_tv_active_leaf "active:review.Names#rowArrTaken([[II)I:0" ["review.Names#rowArrTaken([[II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0") "review.Names#rowArrTaken([[II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#rowArrTaken([[II)I") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#rowArrTaken([[II)I" (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#rowArrTaken([[II)I" (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#rowArrTaken([[II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#rowArrTaken([[II)I"

achates_tv_route_record _root_.Ir.doc "review.Names#rowArrTaken([[II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0") "review.Names#rowArrTaken([[II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#rowArrTaken([[II)I:0") "review.Names#rowArrTaken([[II)I"

achates_tv_words _root_.Ir.doc "review.Names#rowArrTaken([[II)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#temporaries(IIIIII)[I"

achates_tv_active_leaf "active:review.Names#temporaries(IIIIII)[I:0" ["review.Names#temporaries(IIIIII)[I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0") "review.Names#temporaries(IIIIII)[I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#temporaries(IIIIII)[I") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#temporaries(IIIIII)[I" (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#temporaries(IIIIII)[I" (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_reads _root_.Ir.doc "review.Names#temporaries(IIIIII)[I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#temporaries(IIIIII)[I"

achates_tv_route_record _root_.Ir.doc "review.Names#temporaries(IIIIII)[I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0") "review.Names#temporaries(IIIIII)[I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#temporaries(IIIIII)[I:0") "review.Names#temporaries(IIIIII)[I"

achates_tv_words _root_.Ir.doc "review.Names#temporaries(IIIIII)[I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.fuel.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Names.fuel.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Names.fuel.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Names#fuel([II)I" _root_.review.Names.fuel

achates_tv_scalar_entry _root_.Ir.doc "review.Names#globals([I[IIII)I" _root_.review.Names.globals

achates_tv_scalar_entry _root_.Ir.doc "review.Names#lenTaken([I)I" _root_.review.Names.lenTaken

achates_tv_scalar_entry _root_.Ir.doc "review.Names#rowArrTaken([[II)I" _root_.review.Names.rowArrTaken

achates_tv_scalar_entry _root_.Ir.doc "review.Names#temporaries(IIIIII)[I" _root_.review.Names.temporaries

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#fuel([II)I" _root_.review.Names.fuel _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#fuel([II)I" _root_.review.Names.fuel _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Names#fuel([II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpge,place.elem,place.local,stmt.assign,stmt.break,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.loop,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Names.fuel.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#fuel([II)I" _root_.review.Names.fuel [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#globals([I[IIII)I" _root_.review.Names.globals _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#globals([I[IIII)I" _root_.review.Names.globals _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Names#globals([I[IIII)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.multianewarray,op.iadd,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Names.globals.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#globals([I[IIII)I" _root_.review.Names.globals [0, 1] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#lenTaken([I)I" _root_.review.Names.lenTaken _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#lenTaken([I)I" _root_.review.Names.lenTaken _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Names#lenTaken([I)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem review.Names.lenTaken.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#lenTaken([I)I" _root_.review.Names.lenTaken [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#rowArrTaken([[II)I" _root_.review.Names.rowArrTaken _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#rowArrTaken([[II)I" _root_.review.Names.rowArrTaken _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Names#rowArrTaken([[II)I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,op.iadd,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.arr,written-parameter
-- tv-covered: yes
theorem review.Names.rowArrTaken.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#rowArrTaken([[II)I" _root_.review.Names.rowArrTaken [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#temporaries(IIIIII)[I" _root_.review.Names.temporaries _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#temporaries(IIIIII)[I" _root_.review.Names.temporaries _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Names#temporaries(IIIIII)[I"
-- tv-kinds: expr.alen,expr.binop,expr.const,expr.load,expr.newarray,expr.unop,op.iadd,op.iand,op.idiv,op.ineg,op.ior,op.irem,op.isub,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.newsize,stmt.check.nonnull,stmt.return,stmt.store,stmt.switch,type.I,type.arr
-- tv-covered: yes
theorem review.Names.temporaries.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#temporaries(IIIIII)[I" _root_.review.Names.temporaries [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
