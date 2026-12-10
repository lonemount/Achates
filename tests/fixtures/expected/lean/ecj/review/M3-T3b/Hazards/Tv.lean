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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Hazards#chars([C[S)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Hazards#div(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Hazards#rows([[BI)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#chars([C[S)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#div(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#rows([[BI)V"

achates_tv_activation_root _root_.Ir.doc "review.Hazards#chars([C[S)I"

achates_tv_active_leaf "active:review.Hazards#chars([C[S)I:0" ["review.Hazards#chars([C[S)I"]

achates_tv_order_key (achates_tv_active% "active:review.Hazards#chars([C[S)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Hazards#chars([C[S)I:0") "review.Hazards#chars([C[S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Hazards#chars([C[S)I") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Hazards#chars([C[S)I" (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Hazards#chars([C[S)I" (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_reads _root_.Ir.doc "review.Hazards#chars([C[S)I"

achates_tv_empty_reads _root_.Ir.doc "review.Hazards#chars([C[S)I"

achates_tv_route_record _root_.Ir.doc "review.Hazards#chars([C[S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0") "review.Hazards#chars([C[S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#chars([C[S)I:0") "review.Hazards#chars([C[S)I"

achates_tv_words _root_.Ir.doc "review.Hazards#chars([C[S)I"

achates_tv_activation_root _root_.Ir.doc "review.Hazards#div(JI)J"

achates_tv_active_leaf "active:review.Hazards#div(JI)J:0" ["review.Hazards#div(JI)J"]

achates_tv_order_key (achates_tv_active% "active:review.Hazards#div(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:review.Hazards#div(JI)J:0") "review.Hazards#div(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Hazards#div(JI)J") (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#div(JI)J:0") (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "review.Hazards#div(JI)J" (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "review.Hazards#div(JI)J" (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_reads _root_.Ir.doc "review.Hazards#div(JI)J"

achates_tv_empty_reads _root_.Ir.doc "review.Hazards#div(JI)J"

achates_tv_route_record _root_.Ir.doc "review.Hazards#div(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#div(JI)J:0") "review.Hazards#div(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#div(JI)J:0") (achates_tv_active% "active:review.Hazards#div(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#div(JI)J:0") "review.Hazards#div(JI)J"

achates_tv_words _root_.Ir.doc "review.Hazards#div(JI)J"

achates_tv_activation_root _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_active_leaf "active:review.Hazards#hazards(ZBSC[BJ[I)I:0" ["review.Hazards#hazards(ZBSC[BJ[I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0") "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I" (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I" (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_reads _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_route_record _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0") "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#hazards(ZBSC[BJ[I)I:0") "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_words _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I"

achates_tv_activation_root _root_.Ir.doc "review.Hazards#rows([[BI)V"

achates_tv_active_leaf "active:review.Hazards#rows([[BI)V:0" ["review.Hazards#rows([[BI)V"]

achates_tv_order_key (achates_tv_active% "active:review.Hazards#rows([[BI)V:0") 0

achates_tv_order (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.Hazards#rows([[BI)V:0") "review.Hazards#rows([[BI)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Hazards#rows([[BI)V") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_activation_included _root_.Ir.doc "review.Hazards#rows([[BI)V" (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.Hazards#rows([[BI)V" (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_reads _root_.Ir.doc "review.Hazards#rows([[BI)V"

achates_tv_empty_reads _root_.Ir.doc "review.Hazards#rows([[BI)V"

achates_tv_route_record _root_.Ir.doc "review.Hazards#rows([[BI)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0") "review.Hazards#rows([[BI)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Hazards#rows([[BI)V:0") "review.Hazards#rows([[BI)V"

achates_tv_words _root_.Ir.doc "review.Hazards#rows([[BI)V"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Hazards#chars([C[S)I" _root_.review.Hazards.chars

achates_tv_scalar_entry _root_.Ir.doc "review.Hazards#div(JI)J" _root_.review.Hazards.div

achates_tv_scalar_entry _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I" _root_.review.Hazards.hazards

achates_tv_scalar_entry _root_.Ir.doc "review.Hazards#rows([[BI)V" _root_.review.Hazards.rows

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#chars([C[S)I" _root_.review.Hazards.chars _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#chars([C[S)I" _root_.review.Hazards.chars _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Hazards#chars([C[S)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.C,type.I,type.S,type.arr,written-parameter
-- tv-covered: yes
theorem review.Hazards.chars.tv : _root_.Sem.tv _root_.Ir.doc "review.Hazards#chars([C[S)I" _root_.review.Hazards.chars [0] [(.nonnull 0), (.nonnull 1), (.unshared 0), (.unshared 1), (.disjoint 0 1), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Hazards#div(JI)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.idiv,op.ladd,op.lrem,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem review.Hazards.div.tv : _root_.Sem.tv _root_.Ir.doc "review.Hazards#div(JI)J" _root_.review.Hazards.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#hazards(ZBSC[BJ[I)I" _root_.review.Hazards.hazards _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#hazards(ZBSC[BJ[I)I" _root_.review.Hazards.hazards _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Hazards#hazards(ZBSC[BJ[I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2b,op.iadd,op.icmpeq,op.ishr,op.l2i,op.ldiv,op.ofBool,op.ofByte,op.ofChar,op.ofShort,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,stmt.store,type.B,type.C,type.I,type.J,type.S,type.Z,type.arr,written-parameter
-- tv-covered: yes
theorem review.Hazards.hazards.tv : _root_.Sem.tv _root_.Ir.doc "review.Hazards#hazards(ZBSC[BJ[I)I" _root_.review.Hazards.hazards [4] [(.nonnull 4), (.nonnull 6), (.unshared 4), (.unshared 6), (.disjoint 4 6), (.inRange 0), (.inRange 1), (.inRange 2), (.inRange 3), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#rows([[BI)V" _root_.review.Hazards.rows _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "review.Hazards#rows([[BI)V" _root_.review.Hazards.rows _root_.Sem.Tv.Direction.backward

-- tv-method: "review.Hazards#rows([[BI)V"
-- tv-kinds: expr.const,expr.conv,expr.load,op.i2b,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.B,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem review.Hazards.rows.tv : _root_.Sem.tv _root_.Ir.doc "review.Hazards#rows([[BI)V" _root_.review.Hazards.rows [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
