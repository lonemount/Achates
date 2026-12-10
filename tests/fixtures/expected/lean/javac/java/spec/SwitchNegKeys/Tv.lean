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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeys#extremes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeys#negLow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeys#extremes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeys#negLow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeys#crossZero(I)I:0" ["spec.SwitchNegKeys#crossZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0") "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0") "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#crossZero(I)I:0") "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeys#extremes(I)I:0" ["spec.SwitchNegKeys#extremes(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0") "spec.SwitchNegKeys#extremes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0") "spec.SwitchNegKeys#extremes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#extremes(I)I:0") "spec.SwitchNegKeys#extremes(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeys#minMaxOnly(I)I:0" ["spec.SwitchNegKeys#minMaxOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0") "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0") "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#minMaxOnly(I)I:0") "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeys#negLow(I)I:0" ["spec.SwitchNegKeys#negLow(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0") "spec.SwitchNegKeys#negLow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0") "spec.SwitchNegKeys#negLow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negLow(I)I:0") "spec.SwitchNegKeys#negLow(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeys#negOnly(I)I:0" ["spec.SwitchNegKeys#negOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0") "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0") "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negOnly(I)I:0") "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_active_leaf "active:spec.SwitchNegKeys#negSparseShift(I)I:0" ["spec.SwitchNegKeys#negSparseShift(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0") "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I" (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0") "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchNegKeys#negSparseShift(I)I:0") "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I" _root_.spec.SwitchNegKeys.crossZero

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I" _root_.spec.SwitchNegKeys.extremes

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I" _root_.spec.SwitchNegKeys.minMaxOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I" _root_.spec.SwitchNegKeys.negLow

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I" _root_.spec.SwitchNegKeys.negOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I" _root_.spec.SwitchNegKeys.negSparseShift

-- tv-method: "spec.SwitchNegKeys#crossZero(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeys.crossZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeys#crossZero(I)I" _root_.spec.SwitchNegKeys.crossZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeys#extremes(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeys.extremes.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeys#extremes(I)I" _root_.spec.SwitchNegKeys.extremes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeys#minMaxOnly(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeys.minMaxOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeys#minMaxOnly(I)I" _root_.spec.SwitchNegKeys.minMaxOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeys#negLow(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeys.negLow.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeys#negLow(I)I" _root_.spec.SwitchNegKeys.negLow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeys#negOnly(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeys.negOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeys#negOnly(I)I" _root_.spec.SwitchNegKeys.negOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchNegKeys#negSparseShift(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchNegKeys.negSparseShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchNegKeys#negSparseShift(I)I" _root_.spec.SwitchNegKeys.negSparseShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
