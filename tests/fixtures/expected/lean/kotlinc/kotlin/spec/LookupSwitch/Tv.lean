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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LookupSwitchKt#sparse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LookupSwitchKt#sparse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_active_leaf "active:spec.LookupSwitchKt#negKeysScaled(I)I:0" ["spec.LookupSwitchKt#negKeysScaled(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0") "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0") "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#negKeysScaled(I)I:0") "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_words _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I"

achates_tv_active_leaf "active:spec.LookupSwitchKt#sparse(I)I:0" ["spec.LookupSwitchKt#sparse(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0") "spec.LookupSwitchKt#sparse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0") "spec.LookupSwitchKt#sparse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#sparse(I)I:0") "spec.LookupSwitchKt#sparse(I)I"

achates_tv_words _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_active_leaf "active:spec.LookupSwitchKt#twoKeys(I)I:0" ["spec.LookupSwitchKt#twoKeys(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0") "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0") "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#twoKeys(I)I:0") "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_words _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_active_leaf "active:spec.LookupSwitchKt#unsortedScaled(I)I:0" ["spec.LookupSwitchKt#unsortedScaled(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0") "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0") "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#unsortedScaled(I)I:0") "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_words _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_active_leaf "active:spec.LookupSwitchKt#viaBreak(I)I:0" ["spec.LookupSwitchKt#viaBreak(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0") "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0") "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaBreak(I)I:0") "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_words _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_active_leaf "active:spec.LookupSwitchKt#viaShift(I)I:0" ["spec.LookupSwitchKt#viaShift(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0") "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I" (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0") "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LookupSwitchKt#viaShift(I)I:0") "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_words _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I" _root_.spec.LookupSwitchKt.negKeysScaled

achates_tv_scalar_entry _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I" _root_.spec.LookupSwitchKt.sparse

achates_tv_scalar_entry _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I" _root_.spec.LookupSwitchKt.twoKeys

achates_tv_scalar_entry _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I" _root_.spec.LookupSwitchKt.unsortedScaled

achates_tv_scalar_entry _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I" _root_.spec.LookupSwitchKt.viaBreak

achates_tv_scalar_entry _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I" _root_.spec.LookupSwitchKt.viaShift

-- tv-method: "spec.LookupSwitchKt#negKeysScaled(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.LookupSwitchKt.negKeysScaled.tv : _root_.Sem.tv _root_.Ir.doc "spec.LookupSwitchKt#negKeysScaled(I)I" _root_.spec.LookupSwitchKt.negKeysScaled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LookupSwitchKt#sparse(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.LookupSwitchKt.sparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.LookupSwitchKt#sparse(I)I" _root_.spec.LookupSwitchKt.sparse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LookupSwitchKt#twoKeys(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.LookupSwitchKt.twoKeys.tv : _root_.Sem.tv _root_.Ir.doc "spec.LookupSwitchKt#twoKeys(I)I" _root_.spec.LookupSwitchKt.twoKeys [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LookupSwitchKt#unsortedScaled(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.LookupSwitchKt.unsortedScaled.tv : _root_.Sem.tv _root_.Ir.doc "spec.LookupSwitchKt#unsortedScaled(I)I" _root_.spec.LookupSwitchKt.unsortedScaled [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LookupSwitchKt#viaBreak(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,expr.unop,op.imul,op.ineg,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.LookupSwitchKt.viaBreak.tv : _root_.Sem.tv _root_.Ir.doc "spec.LookupSwitchKt#viaBreak(I)I" _root_.spec.LookupSwitchKt.viaBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LookupSwitchKt#viaShift(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.LookupSwitchKt.viaShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.LookupSwitchKt#viaShift(I)I" _root_.spec.LookupSwitchKt.viaShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
