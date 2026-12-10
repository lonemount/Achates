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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLong#div(JJ)J:0" ["pitfall.PitDivZeroLong#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0") "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0") "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#div(JJ)J:0") "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLong#divByZero(J)J:0" ["pitfall.PitDivZeroLong#divByZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0") "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0") "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#divByZero(J)J:0") "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLong#rem(JJ)J:0" ["pitfall.PitDivZeroLong#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0") "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0") "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#rem(JJ)J:0") "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLong#remByZero(J)J:0" ["pitfall.PitDivZeroLong#remByZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0") "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0") "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#remByZero(J)J:0") "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0" ["pitfall.PitDivZeroLong#zeroDiv(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0") "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0") "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroDiv(J)J:0") "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_active_leaf "active:pitfall.PitDivZeroLong#zeroRem(J)J:0" ["pitfall.PitDivZeroLong#zeroRem(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0") "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J" (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0") "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitDivZeroLong#zeroRem(J)J:0") "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J" _root_.pitfall.PitDivZeroLong.div

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J" _root_.pitfall.PitDivZeroLong.divByZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J" _root_.pitfall.PitDivZeroLong.rem

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J" _root_.pitfall.PitDivZeroLong.remByZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J" _root_.pitfall.PitDivZeroLong.zeroDiv

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J" _root_.pitfall.PitDivZeroLong.zeroRem

-- tv-method: "pitfall.PitDivZeroLong#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLong.div.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLong#div(JJ)J" _root_.pitfall.PitDivZeroLong.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLong#divByZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLong.divByZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLong#divByZero(J)J" _root_.pitfall.PitDivZeroLong.divByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLong#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLong.rem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLong#rem(JJ)J" _root_.pitfall.PitDivZeroLong.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLong#remByZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLong.remByZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLong#remByZero(J)J" _root_.pitfall.PitDivZeroLong.remByZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLong#zeroDiv(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLong.zeroDiv.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLong#zeroDiv(J)J" _root_.pitfall.PitDivZeroLong.zeroDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitDivZeroLong#zeroRem(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitDivZeroLong.zeroRem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitDivZeroLong#zeroRem(J)J" _root_.pitfall.PitDivZeroLong.zeroRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
