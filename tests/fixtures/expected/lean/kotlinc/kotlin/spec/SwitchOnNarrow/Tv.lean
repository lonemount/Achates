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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0" ["spec.SwitchOnNarrowKt#onByteDense(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0") "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0") "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteDense(B)I:0") "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0" ["spec.SwitchOnNarrowKt#onByteSparse(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0") "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0") "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onByteSparse(B)I:0") "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0" ["spec.SwitchOnNarrowKt#onCharDense(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0") "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0") "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharDense(C)I:0") "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0" ["spec.SwitchOnNarrowKt#onCharSparse(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0") "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0") "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onCharSparse(C)I:0") "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrowKt#onShort(S)I:0" ["spec.SwitchOnNarrowKt#onShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0") "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I" (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0") "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrowKt#onShort(S)I:0") "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I" _root_.spec.SwitchOnNarrowKt.onByteDense

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I" _root_.spec.SwitchOnNarrowKt.onByteSparse

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I" _root_.spec.SwitchOnNarrowKt.onCharDense

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I" _root_.spec.SwitchOnNarrowKt.onCharSparse

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I" _root_.spec.SwitchOnNarrowKt.onShort

-- tv-method: "spec.SwitchOnNarrowKt#onByteDense(B)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrowKt.onByteDense.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteDense(B)I" _root_.spec.SwitchOnNarrowKt.onByteDense [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrowKt#onByteSparse(B)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofByte,place.local,stmt.assign,stmt.if,stmt.return,type.B,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrowKt.onByteSparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrowKt#onByteSparse(B)I" _root_.spec.SwitchOnNarrowKt.onByteSparse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrowKt#onCharDense(C)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,stmt.switch,type.C,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrowKt.onCharDense.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharDense(C)I" _root_.spec.SwitchOnNarrowKt.onCharDense [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrowKt#onCharSparse(C)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,stmt.switch,type.C,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrowKt.onCharSparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrowKt#onCharSparse(C)I" _root_.spec.SwitchOnNarrowKt.onCharSparse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrowKt#onShort(S)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpne,op.ofShort,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.S
-- tv-covered: yes
theorem spec.SwitchOnNarrowKt.onShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrowKt#onShort(S)I" _root_.spec.SwitchOnNarrowKt.onShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
