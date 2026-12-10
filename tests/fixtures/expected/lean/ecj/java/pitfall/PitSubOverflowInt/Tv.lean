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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_active_leaf "active:pitfall.PitSubOverflowInt#fromZero(I)I:0" ["pitfall.PitSubOverflowInt#fromZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0") "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0") "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#fromZero(I)I:0") "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_active_leaf "active:pitfall.PitSubOverflowInt#sub(II)I:0" ["pitfall.PitSubOverflowInt#sub(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0") "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0") "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#sub(II)I:0") "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_active_leaf "active:pitfall.PitSubOverflowInt#subMax(I)I:0" ["pitfall.PitSubOverflowInt#subMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0") "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0") "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMax(I)I:0") "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_active_leaf "active:pitfall.PitSubOverflowInt#subMin(I)I:0" ["pitfall.PitSubOverflowInt#subMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0") "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0") "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subMin(I)I:0") "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_active_leaf "active:pitfall.PitSubOverflowInt#subOne(I)I:0" ["pitfall.PitSubOverflowInt#subOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0") "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I" (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0") "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitSubOverflowInt#subOne(I)I:0") "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I" _root_.pitfall.PitSubOverflowInt.fromZero

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I" _root_.pitfall.PitSubOverflowInt.sub

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I" _root_.pitfall.PitSubOverflowInt.subMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I" _root_.pitfall.PitSubOverflowInt.subMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I" _root_.pitfall.PitSubOverflowInt.subOne

-- tv-method: "pitfall.PitSubOverflowInt#fromZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitSubOverflowInt.fromZero.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowInt#fromZero(I)I" _root_.pitfall.PitSubOverflowInt.fromZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowInt#sub(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitSubOverflowInt.sub.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowInt#sub(II)I" _root_.pitfall.PitSubOverflowInt.sub [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowInt#subMax(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitSubOverflowInt.subMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowInt#subMax(I)I" _root_.pitfall.PitSubOverflowInt.subMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowInt#subMin(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitSubOverflowInt.subMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowInt#subMin(I)I" _root_.pitfall.PitSubOverflowInt.subMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitSubOverflowInt#subOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitSubOverflowInt.subOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitSubOverflowInt#subOne(I)I" _root_.pitfall.PitSubOverflowInt.subOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
