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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinInt#neg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinInt#neg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I"

achates_tv_active_leaf "active:pitfall.PitNegMinInt#neg(I)I:0" ["pitfall.PitNegMinInt#neg(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0") "pitfall.PitNegMinInt#neg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0") "pitfall.PitNegMinInt#neg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#neg(I)I:0") "pitfall.PitNegMinInt#neg(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_active_leaf "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0" ["pitfall.PitNegMinInt#negMinPlusMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0") "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0") "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negMinPlusMin(I)I:0") "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_active_leaf "active:pitfall.PitNegMinInt#negNeg(I)I:0" ["pitfall.PitNegMinInt#negNeg(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0") "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0") "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#negNeg(I)I:0") "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_active_leaf "active:pitfall.PitNegMinInt#subFromZero(I)I:0" ["pitfall.PitNegMinInt#subFromZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0") "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I" (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0") "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitNegMinInt#subFromZero(I)I:0") "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I" _root_.pitfall.PitNegMinInt.neg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I" _root_.pitfall.PitNegMinInt.negMinPlusMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I" _root_.pitfall.PitNegMinInt.negNeg

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I" _root_.pitfall.PitNegMinInt.subFromZero

-- tv-method: "pitfall.PitNegMinInt#neg(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNegMinInt.neg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinInt#neg(I)I" _root_.pitfall.PitNegMinInt.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNegMinInt#negMinPlusMin(I)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.iadd,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNegMinInt.negMinPlusMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinInt#negMinPlusMin(I)I" _root_.pitfall.PitNegMinInt.negMinPlusMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNegMinInt#negNeg(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNegMinInt.negNeg.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinInt#negNeg(I)I" _root_.pitfall.PitNegMinInt.negNeg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitNegMinInt#subFromZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitNegMinInt.subFromZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitNegMinInt#subFromZero(I)I" _root_.pitfall.PitNegMinInt.subFromZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
