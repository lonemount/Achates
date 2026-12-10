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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinInt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinInt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I"

achates_tv_active_leaf "active:pitfall.PitDivMinInt#div(II)I:0" ["pitfall.PitDivMinInt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0") "pitfall.PitDivMinInt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I" (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I" (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0") "pitfall.PitDivMinInt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#div(II)I:0") "pitfall.PitDivMinInt#div(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_active_leaf "active:pitfall.PitDivMinInt#divByNegOne(I)I:0" ["pitfall.PitDivMinInt#divByNegOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0") "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I" (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I" (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0") "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divByNegOne(I)I:0") "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_active_leaf "active:pitfall.PitDivMinInt#divThenNeg(I)I:0" ["pitfall.PitDivMinInt#divThenNeg(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0") "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I" (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I" (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0") "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#divThenNeg(I)I:0") "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_active_leaf "active:pitfall.PitDivMinInt#minDivBy(I)I:0" ["pitfall.PitDivMinInt#minDivBy(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0") "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I" (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I" (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0") "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinInt#minDivBy(I)I:0") "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I" _root_.pitfall.PitDivMinInt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I" _root_.pitfall.PitDivMinInt.divByNegOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I" _root_.pitfall.PitDivMinInt.divThenNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I" _root_.pitfall.PitDivMinInt.minDivBy

-- tv-method: "pitfall.PitDivMinInt#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivMinInt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinInt#div(II)I" _root_.pitfall.PitDivMinInt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivMinInt#divByNegOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivMinInt.divByNegOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinInt#divByNegOne(I)I" _root_.pitfall.PitDivMinInt.divByNegOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivMinInt#divThenNeg(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.idiv,op.ineg,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivMinInt.divThenNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinInt#divThenNeg(I)I" _root_.pitfall.PitDivMinInt.divThenNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivMinInt#minDivBy(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitDivMinInt.minDivBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinInt#minDivBy(I)I" _root_.pitfall.PitDivMinInt.minDivBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
