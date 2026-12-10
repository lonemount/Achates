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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_active_leaf "active:pitfall.PitMulOverflowInt#mul(II)I:0" ["pitfall.PitMulOverflowInt#mul(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0") "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0") "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mul(II)I:0") "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_active_leaf "active:pitfall.PitMulOverflowInt#mulMax(I)I:0" ["pitfall.PitMulOverflowInt#mulMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0") "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0") "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMax(I)I:0") "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_active_leaf "active:pitfall.PitMulOverflowInt#mulMin(I)I:0" ["pitfall.PitMulOverflowInt#mulMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0") "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0") "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#mulMin(I)I:0") "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_active_leaf "active:pitfall.PitMulOverflowInt#square(I)I:0" ["pitfall.PitMulOverflowInt#square(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0") "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I" (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0") "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#square(I)I:0") "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0" ["pitfall.PitMulOverflowInt#widenAfter(II)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0") "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J" (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J" (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0") "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenAfter(II)J:0") "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_active_leaf "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0" ["pitfall.PitMulOverflowInt#widenBefore(II)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0") "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J" (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J" (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0") "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitMulOverflowInt#widenBefore(II)J:0") "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_words _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I" _root_.pitfall.PitMulOverflowInt.mul

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I" _root_.pitfall.PitMulOverflowInt.mulMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I" _root_.pitfall.PitMulOverflowInt.mulMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I" _root_.pitfall.PitMulOverflowInt.square

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J" _root_.pitfall.PitMulOverflowInt.widenAfter

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J" _root_.pitfall.PitMulOverflowInt.widenBefore

-- tv-method: "pitfall.PitMulOverflowInt#mul(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitMulOverflowInt.mul.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowInt#mul(II)I" _root_.pitfall.PitMulOverflowInt.mul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowInt#mulMax(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitMulOverflowInt.mulMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMax(I)I" _root_.pitfall.PitMulOverflowInt.mulMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowInt#mulMin(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitMulOverflowInt.mulMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowInt#mulMin(I)I" _root_.pitfall.PitMulOverflowInt.mulMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowInt#square(I)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitMulOverflowInt.square.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowInt#square(I)I" _root_.pitfall.PitMulOverflowInt.square [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowInt#widenAfter(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.imul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowInt.widenAfter.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowInt#widenAfter(II)J" _root_.pitfall.PitMulOverflowInt.widenAfter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitMulOverflowInt#widenBefore(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitMulOverflowInt.widenBefore.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitMulOverflowInt#widenBefore(II)J" _root_.pitfall.PitMulOverflowInt.widenBefore [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
