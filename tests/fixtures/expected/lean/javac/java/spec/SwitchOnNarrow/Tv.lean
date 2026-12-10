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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrow#fallThrough(B)I:0" ["spec.SwitchOnNarrow#fallThrough(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0") "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I" (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I" (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0") "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#fallThrough(B)I:0") "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrow#onByteDense(B)I:0" ["spec.SwitchOnNarrow#onByteDense(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0") "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0") "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteDense(B)I:0") "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrow#onByteSparse(B)I:0" ["spec.SwitchOnNarrow#onByteSparse(B)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0") "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0") "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onByteSparse(B)I:0") "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrow#onCharDense(C)I:0" ["spec.SwitchOnNarrow#onCharDense(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0") "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0") "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharDense(C)I:0") "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrow#onCharSparse(C)I:0" ["spec.SwitchOnNarrow#onCharSparse(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0") "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0") "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onCharSparse(C)I:0") "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_active_leaf "active:spec.SwitchOnNarrow#onShort(S)I:0" ["spec.SwitchOnNarrow#onShort(S)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0") "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I" (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0") "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchOnNarrow#onShort(S)I:0") "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_words _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I" _root_.spec.SwitchOnNarrow.fallThrough

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I" _root_.spec.SwitchOnNarrow.onByteDense

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I" _root_.spec.SwitchOnNarrow.onByteSparse

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I" _root_.spec.SwitchOnNarrow.onCharDense

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I" _root_.spec.SwitchOnNarrow.onCharSparse

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I" _root_.spec.SwitchOnNarrow.onShort

-- tv-method: "spec.SwitchOnNarrow#fallThrough(B)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.ofByte,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.B,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrow.fallThrough.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrow#fallThrough(B)I" _root_.spec.SwitchOnNarrow.fallThrough [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrow#onByteDense(B)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,stmt.switch,type.B,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrow.onByteDense.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrow#onByteDense(B)I" _root_.spec.SwitchOnNarrow.onByteDense [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrow#onByteSparse(B)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofByte,place.local,stmt.assign,stmt.return,stmt.switch,type.B,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrow.onByteSparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrow#onByteSparse(B)I" _root_.spec.SwitchOnNarrow.onByteSparse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrow#onCharDense(C)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,stmt.switch,type.C,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrow.onCharDense.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrow#onCharDense(C)I" _root_.spec.SwitchOnNarrow.onCharDense [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrow#onCharSparse(C)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,stmt.switch,type.C,type.I
-- tv-covered: yes
theorem spec.SwitchOnNarrow.onCharSparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrow#onCharSparse(C)I" _root_.spec.SwitchOnNarrow.onCharSparse [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchOnNarrow#onShort(S)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofShort,place.local,stmt.assign,stmt.return,stmt.switch,type.I,type.S
-- tv-covered: yes
theorem spec.SwitchOnNarrow.onShort.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchOnNarrow#onShort(S)I" _root_.spec.SwitchOnNarrow.onShort [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
