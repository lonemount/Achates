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

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowLong#mul(JJ)J:0" ["pitfall.PitMulOverflowLong#mul(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0") "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0") "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mul(JJ)J:0") "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowLong#mulMax(J)J:0" ["pitfall.PitMulOverflowLong#mulMax(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0") "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0") "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMax(J)J:0") "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowLong#mulMin(J)J:0" ["pitfall.PitMulOverflowLong#mulMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0") "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0") "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulMin(J)J:0") "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0" ["pitfall.PitMulOverflowLong#mulTwoPow32(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0") "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0") "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#mulTwoPow32(J)J:0") "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowLong#square(J)J:0" ["pitfall.PitMulOverflowLong#square(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0") "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J" (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0") "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowLong#square(J)J:0") "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J" _root_.pitfall.PitMulOverflowLong.mul

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J" _root_.pitfall.PitMulOverflowLong.mulMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J" _root_.pitfall.PitMulOverflowLong.mulMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J" _root_.pitfall.PitMulOverflowLong.mulTwoPow32

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J" _root_.pitfall.PitMulOverflowLong.square

-- tv-method: "pitfall.PitMulOverflowLong#mul(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowLong.mul.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowLong#mul(JJ)J" _root_.pitfall.PitMulOverflowLong.mul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowLong#mulMax(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowLong.mulMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMax(J)J" _root_.pitfall.PitMulOverflowLong.mulMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowLong#mulMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowLong.mulMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowLong#mulMin(J)J" _root_.pitfall.PitMulOverflowLong.mulMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowLong#mulTwoPow32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowLong.mulTwoPow32.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowLong#mulTwoPow32(J)J" _root_.pitfall.PitMulOverflowLong.mulTwoPow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowLong#square(J)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowLong.square.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowLong#square(J)J" _root_.pitfall.PitMulOverflowLong.square [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
