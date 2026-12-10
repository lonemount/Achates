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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithKt#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithKt#mul(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithKt#neg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ArithKt#sub(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithKt#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithKt#mul(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithKt#neg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ArithKt#sub(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithKt#add(II)I"

achates_tv_active_leaf "active:spec.ArithKt#add(II)I:0" ["spec.ArithKt#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithKt#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithKt#add(II)I:0") "spec.ArithKt#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithKt#add(II)I") (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#add(II)I:0") (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithKt#add(II)I" (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithKt#add(II)I" (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithKt#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithKt#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithKt#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#add(II)I:0") "spec.ArithKt#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#add(II)I:0") (achates_tv_active% "active:spec.ArithKt#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#add(II)I:0") "spec.ArithKt#add(II)I"

achates_tv_words _root_.Ir.doc "spec.ArithKt#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithKt#mul(II)I"

achates_tv_active_leaf "active:spec.ArithKt#mul(II)I:0" ["spec.ArithKt#mul(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithKt#mul(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithKt#mul(II)I:0") "spec.ArithKt#mul(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithKt#mul(II)I") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithKt#mul(II)I" (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithKt#mul(II)I" (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithKt#mul(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithKt#mul(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithKt#mul(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0") "spec.ArithKt#mul(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#mul(II)I:0") "spec.ArithKt#mul(II)I"

achates_tv_words _root_.Ir.doc "spec.ArithKt#mul(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithKt#neg(I)I"

achates_tv_active_leaf "active:spec.ArithKt#neg(I)I:0" ["spec.ArithKt#neg(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithKt#neg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithKt#neg(I)I:0") "spec.ArithKt#neg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithKt#neg(I)I") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithKt#neg(I)I" (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithKt#neg(I)I" (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithKt#neg(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithKt#neg(I)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithKt#neg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0") "spec.ArithKt#neg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#neg(I)I:0") "spec.ArithKt#neg(I)I"

achates_tv_words _root_.Ir.doc "spec.ArithKt#neg(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.ArithKt#sub(II)I"

achates_tv_active_leaf "active:spec.ArithKt#sub(II)I:0" ["spec.ArithKt#sub(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.ArithKt#sub(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ArithKt#sub(II)I:0") "spec.ArithKt#sub(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ArithKt#sub(II)I") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.ArithKt#sub(II)I" (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ArithKt#sub(II)I" (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.ArithKt#sub(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.ArithKt#sub(II)I"

achates_tv_route_record _root_.Ir.doc "spec.ArithKt#sub(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0") "spec.ArithKt#sub(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ArithKt#sub(II)I:0") "spec.ArithKt#sub(II)I"

achates_tv_words _root_.Ir.doc "spec.ArithKt#sub(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithKt#add(II)I" _root_.spec.ArithKt.add

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithKt#mul(II)I" _root_.spec.ArithKt.mul

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithKt#neg(I)I" _root_.spec.ArithKt.neg

achates_tv_scalar_entry _root_.Ir.doc "spec.ArithKt#sub(II)I" _root_.spec.ArithKt.sub

-- tv-method: "spec.ArithKt#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithKt.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithKt#add(II)I" _root_.spec.ArithKt.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithKt#mul(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithKt.mul.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithKt#mul(II)I" _root_.spec.ArithKt.mul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithKt#neg(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithKt.neg.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithKt#neg(I)I" _root_.spec.ArithKt.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ArithKt#sub(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ArithKt.sub.tv : _root_.Sem.tv _root_.Ir.doc "spec.ArithKt#sub(II)I" _root_.spec.ArithKt.sub [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
