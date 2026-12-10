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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_active_leaf "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0" ["pitfall.PitSubOverflowLongKt#fromZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0") "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0") "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#fromZero(J)J:0") "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_active_leaf "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0" ["pitfall.PitSubOverflowLongKt#sub(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0") "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0") "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#sub(JJ)J:0") "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_active_leaf "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0" ["pitfall.PitSubOverflowLongKt#subMax(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0") "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0") "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMax(J)J:0") "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_active_leaf "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0" ["pitfall.PitSubOverflowLongKt#subMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0") "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0") "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subMin(J)J:0") "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_active_leaf "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0" ["pitfall.PitSubOverflowLongKt#subOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0") "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J" (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0") "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowLongKt#subOne(J)J:0") "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J" _root_.pitfall.PitSubOverflowLongKt.fromZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J" _root_.pitfall.PitSubOverflowLongKt.sub

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J" _root_.pitfall.PitSubOverflowLongKt.subMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J" _root_.pitfall.PitSubOverflowLongKt.subMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J" _root_.pitfall.PitSubOverflowLongKt.subOne

-- tv-method: "pitfall.PitSubOverflowLongKt#fromZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitSubOverflowLongKt.fromZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowLongKt#fromZero(J)J" _root_.pitfall.PitSubOverflowLongKt.fromZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowLongKt#sub(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitSubOverflowLongKt.sub.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowLongKt#sub(JJ)J" _root_.pitfall.PitSubOverflowLongKt.sub [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowLongKt#subMax(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitSubOverflowLongKt.subMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMax(J)J" _root_.pitfall.PitSubOverflowLongKt.subMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowLongKt#subMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitSubOverflowLongKt.subMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subMin(J)J" _root_.pitfall.PitSubOverflowLongKt.subMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowLongKt#subOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitSubOverflowLongKt.subOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowLongKt#subOne(J)J" _root_.pitfall.PitSubOverflowLongKt.subOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
