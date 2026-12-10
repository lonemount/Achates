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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeysKt#crossZero(I)I:0" ["spec.SwitchNegKeysKt#crossZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0") "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0") "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#crossZero(I)I:0") "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeysKt#extremes(I)I:0" ["spec.SwitchNegKeysKt#extremes(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0") "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0") "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#extremes(I)I:0") "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0" ["spec.SwitchNegKeysKt#minMaxOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0") "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0") "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#minMaxOnly(I)I:0") "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeysKt#negLow(I)I:0" ["spec.SwitchNegKeysKt#negLow(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0") "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0") "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negLow(I)I:0") "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeysKt#negOnly(I)I:0" ["spec.SwitchNegKeysKt#negOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0") "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0") "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negOnly(I)I:0") "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0" ["spec.SwitchNegKeysKt#negSparseShift(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0") "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I" (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0") "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeysKt#negSparseShift(I)I:0") "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I" _root_.spec.SwitchNegKeysKt.crossZero

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I" _root_.spec.SwitchNegKeysKt.extremes

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I" _root_.spec.SwitchNegKeysKt.minMaxOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I" _root_.spec.SwitchNegKeysKt.negLow

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I" _root_.spec.SwitchNegKeysKt.negOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I" _root_.spec.SwitchNegKeysKt.negSparseShift

-- tv-method: "spec.SwitchNegKeysKt#crossZero(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeysKt.crossZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeysKt#crossZero(I)I" _root_.spec.SwitchNegKeysKt.crossZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeysKt#extremes(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeysKt.extremes.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeysKt#extremes(I)I" _root_.spec.SwitchNegKeysKt.extremes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeysKt#minMaxOnly(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeysKt.minMaxOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeysKt#minMaxOnly(I)I" _root_.spec.SwitchNegKeysKt.minMaxOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeysKt#negLow(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeysKt.negLow.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeysKt#negLow(I)I" _root_.spec.SwitchNegKeysKt.negLow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeysKt#negOnly(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeysKt.negOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeysKt#negOnly(I)I" _root_.spec.SwitchNegKeysKt.negOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeysKt#negSparseShift(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeysKt.negSparseShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeysKt#negSparseShift(I)I" _root_.spec.SwitchNegKeysKt.negSparseShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
