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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivMinLongKt#div(JJ)J:0" ["pitfall.PitDivMinLongKt#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0") "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0") "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#div(JJ)J:0") "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_active_leaf "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0" ["pitfall.PitDivMinLongKt#divByNegOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0") "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0") "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divByNegOne(J)J:0") "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_active_leaf "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0" ["pitfall.PitDivMinLongKt#divThenNeg(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0") "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0") "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#divThenNeg(J)J:0") "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_active_leaf "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0" ["pitfall.PitDivMinLongKt#minDivBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0") "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J" (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0") "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivMinLongKt#minDivBy(J)J:0") "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J" _root_.pitfall.PitDivMinLongKt.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J" _root_.pitfall.PitDivMinLongKt.divByNegOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J" _root_.pitfall.PitDivMinLongKt.divThenNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J" _root_.pitfall.PitDivMinLongKt.minDivBy

-- tv-method: "pitfall.PitDivMinLongKt#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivMinLongKt.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinLongKt#div(JJ)J" _root_.pitfall.PitDivMinLongKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivMinLongKt#divByNegOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivMinLongKt.divByNegOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinLongKt#divByNegOne(J)J" _root_.pitfall.PitDivMinLongKt.divByNegOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivMinLongKt#divThenNeg(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.ldiv,op.lneg,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivMinLongKt.divThenNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinLongKt#divThenNeg(J)J" _root_.pitfall.PitDivMinLongKt.divThenNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivMinLongKt#minDivBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivMinLongKt.minDivBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivMinLongKt#minDivBy(J)J" _root_.pitfall.PitDivMinLongKt.minDivBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
