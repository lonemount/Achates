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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIntKt#overwrite(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIntKt#sum6(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsIntKt#ten(III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIntKt#overwrite(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIntKt#sum6(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsIntKt#ten(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I"

achates_tv_active_leaf "active:spec.LocalsIntKt#overwrite(II)I:0" ["spec.LocalsIntKt#overwrite(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0") "spec.LocalsIntKt#overwrite(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I" (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I" (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0") "spec.LocalsIntKt#overwrite(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#overwrite(II)I:0") "spec.LocalsIntKt#overwrite(II)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I"

achates_tv_active_leaf "active:spec.LocalsIntKt#sum6(II)I:0" ["spec.LocalsIntKt#sum6(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0") "spec.LocalsIntKt#sum6(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I" (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I" (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0") "spec.LocalsIntKt#sum6(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#sum6(II)I:0") "spec.LocalsIntKt#sum6(II)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_active_leaf "active:spec.LocalsIntKt#swapThroughLocal(II)I:0" ["spec.LocalsIntKt#swapThroughLocal(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0") "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I" (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I" (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0") "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#swapThroughLocal(II)I:0") "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsIntKt#ten(III)I"

achates_tv_active_leaf "active:spec.LocalsIntKt#ten(III)I:0" ["spec.LocalsIntKt#ten(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0") "spec.LocalsIntKt#ten(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsIntKt#ten(III)I") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsIntKt#ten(III)I" (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsIntKt#ten(III)I" (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsIntKt#ten(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsIntKt#ten(III)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsIntKt#ten(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0") "spec.LocalsIntKt#ten(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsIntKt#ten(III)I:0") "spec.LocalsIntKt#ten(III)I"

achates_tv_words _root_.Ir.doc "spec.LocalsIntKt#ten(III)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I" _root_.spec.LocalsIntKt.overwrite

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I" _root_.spec.LocalsIntKt.sum6

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I" _root_.spec.LocalsIntKt.swapThroughLocal

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsIntKt#ten(III)I" _root_.spec.LocalsIntKt.ten

-- tv-method: "spec.LocalsIntKt#overwrite(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIntKt.overwrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIntKt#overwrite(II)I" _root_.spec.LocalsIntKt.overwrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIntKt#sum6(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.isub,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIntKt.sum6.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIntKt#sum6(II)I" _root_.spec.LocalsIntKt.sum6 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIntKt#swapThroughLocal(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIntKt.swapThroughLocal.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIntKt#swapThroughLocal(II)I" _root_.spec.LocalsIntKt.swapThroughLocal [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsIntKt#ten(III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.imul,op.isub,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsIntKt.ten.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsIntKt#ten(III)I" _root_.spec.LocalsIntKt.ten [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
