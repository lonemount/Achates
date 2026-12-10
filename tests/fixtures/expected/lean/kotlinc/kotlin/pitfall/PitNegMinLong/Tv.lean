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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_active_leaf "active:pitfall.PitNegMinLongKt#neg(J)J:0" ["pitfall.PitNegMinLongKt#neg(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0") "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0") "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#neg(J)J:0") "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_active_leaf "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0" ["pitfall.PitNegMinLongKt#negMinPlusMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0") "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0") "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negMinPlusMin(J)J:0") "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_active_leaf "active:pitfall.PitNegMinLongKt#negNeg(J)J:0" ["pitfall.PitNegMinLongKt#negNeg(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0") "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0") "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#negNeg(J)J:0") "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_active_leaf "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0" ["pitfall.PitNegMinLongKt#subFromZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0") "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J" (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0") "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinLongKt#subFromZero(J)J:0") "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J" _root_.pitfall.PitNegMinLongKt.neg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J" _root_.pitfall.PitNegMinLongKt.negMinPlusMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J" _root_.pitfall.PitNegMinLongKt.negNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J" _root_.pitfall.PitNegMinLongKt.subFromZero

-- tv-method: "pitfall.PitNegMinLongKt#neg(J)J"
-- tv-kinds: expr.load,expr.unop,op.lneg,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitNegMinLongKt.neg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinLongKt#neg(J)J" _root_.pitfall.PitNegMinLongKt.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNegMinLongKt#negMinPlusMin(J)J"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.ladd,op.lneg,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitNegMinLongKt.negMinPlusMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinLongKt#negMinPlusMin(J)J" _root_.pitfall.PitNegMinLongKt.negMinPlusMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNegMinLongKt#negNeg(J)J"
-- tv-kinds: expr.load,expr.unop,op.lneg,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitNegMinLongKt.negNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinLongKt#negNeg(J)J" _root_.pitfall.PitNegMinLongKt.negNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNegMinLongKt#subFromZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitNegMinLongKt.subFromZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinLongKt#subFromZero(J)J" _root_.pitfall.PitNegMinLongKt.subFromZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
