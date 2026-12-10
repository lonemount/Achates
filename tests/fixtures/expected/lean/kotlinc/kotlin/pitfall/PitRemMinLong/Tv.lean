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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_active_leaf "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0" ["pitfall.PitRemMinLongKt#minRemBy(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0") "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J" (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J" (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0") "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#minRemBy(J)J:0") "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_active_leaf "active:pitfall.PitRemMinLongKt#rem(JJ)J:0" ["pitfall.PitRemMinLongKt#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0") "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J" (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J" (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0") "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#rem(JJ)J:0") "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_active_leaf "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0" ["pitfall.PitRemMinLongKt#remByNegOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0") "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J" (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J" (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0") "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitRemMinLongKt#remByNegOne(J)J:0") "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J" _root_.pitfall.PitRemMinLongKt.minRemBy

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J" _root_.pitfall.PitRemMinLongKt.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J" _root_.pitfall.PitRemMinLongKt.remByNegOne

-- tv-method: "pitfall.PitRemMinLongKt#minRemBy(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemMinLongKt.minRemBy.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemMinLongKt#minRemBy(J)J" _root_.pitfall.PitRemMinLongKt.minRemBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemMinLongKt#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemMinLongKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemMinLongKt#rem(JJ)J" _root_.pitfall.PitRemMinLongKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitRemMinLongKt#remByNegOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitRemMinLongKt.remByNegOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitRemMinLongKt#remByNegOne(J)J" _root_.pitfall.PitRemMinLongKt.remByNegOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
