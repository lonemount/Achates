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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Arith#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Arith#mul(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Arith#neg(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.Arith#sub(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arith#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arith#mul(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arith#neg(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.Arith#sub(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Arith#add(II)I"

achates_tv_active_leaf "active:spec.Arith#add(II)I:0" ["spec.Arith#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Arith#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Arith#add(II)I:0") "spec.Arith#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arith#add(II)I") (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#add(II)I:0") (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Arith#add(II)I" (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Arith#add(II)I" (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Arith#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Arith#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Arith#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#add(II)I:0") "spec.Arith#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#add(II)I:0") (achates_tv_active% "active:spec.Arith#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#add(II)I:0") "spec.Arith#add(II)I"

achates_tv_words _root_.Ir.doc "spec.Arith#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Arith#mul(II)I"

achates_tv_active_leaf "active:spec.Arith#mul(II)I:0" ["spec.Arith#mul(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Arith#mul(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Arith#mul(II)I:0") "spec.Arith#mul(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arith#mul(II)I") (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#mul(II)I:0") (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Arith#mul(II)I" (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Arith#mul(II)I" (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Arith#mul(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Arith#mul(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Arith#mul(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#mul(II)I:0") "spec.Arith#mul(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#mul(II)I:0") (achates_tv_active% "active:spec.Arith#mul(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#mul(II)I:0") "spec.Arith#mul(II)I"

achates_tv_words _root_.Ir.doc "spec.Arith#mul(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.Arith#neg(I)I"

achates_tv_active_leaf "active:spec.Arith#neg(I)I:0" ["spec.Arith#neg(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Arith#neg(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Arith#neg(I)I:0") "spec.Arith#neg(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arith#neg(I)I") (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#neg(I)I:0") (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Arith#neg(I)I" (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Arith#neg(I)I" (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.Arith#neg(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Arith#neg(I)I"

achates_tv_route_record _root_.Ir.doc "spec.Arith#neg(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#neg(I)I:0") "spec.Arith#neg(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#neg(I)I:0") (achates_tv_active% "active:spec.Arith#neg(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#neg(I)I:0") "spec.Arith#neg(I)I"

achates_tv_words _root_.Ir.doc "spec.Arith#neg(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.Arith#sub(II)I"

achates_tv_active_leaf "active:spec.Arith#sub(II)I:0" ["spec.Arith#sub(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.Arith#sub(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.Arith#sub(II)I:0") "spec.Arith#sub(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.Arith#sub(II)I") (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#sub(II)I:0") (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.Arith#sub(II)I" (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.Arith#sub(II)I" (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.Arith#sub(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.Arith#sub(II)I"

achates_tv_route_record _root_.Ir.doc "spec.Arith#sub(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#sub(II)I:0") "spec.Arith#sub(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#sub(II)I:0") (achates_tv_active% "active:spec.Arith#sub(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.Arith#sub(II)I:0") "spec.Arith#sub(II)I"

achates_tv_words _root_.Ir.doc "spec.Arith#sub(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.Arith#add(II)I" _root_.spec.Arith.add

achates_tv_scalar_entry _root_.Ir.doc "spec.Arith#mul(II)I" _root_.spec.Arith.mul

achates_tv_scalar_entry _root_.Ir.doc "spec.Arith#neg(I)I" _root_.spec.Arith.neg

achates_tv_scalar_entry _root_.Ir.doc "spec.Arith#sub(II)I" _root_.spec.Arith.sub

-- tv-method: "spec.Arith#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Arith.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.Arith#add(II)I" _root_.spec.Arith.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Arith#mul(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Arith.mul.tv : _root_.Sem.tv _root_.Ir.doc "spec.Arith#mul(II)I" _root_.spec.Arith.mul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Arith#neg(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Arith.neg.tv : _root_.Sem.tv _root_.Ir.doc "spec.Arith#neg(I)I" _root_.spec.Arith.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.Arith#sub(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Arith.sub.tv : _root_.Sem.tv _root_.Ir.doc "spec.Arith#sub(II)I" _root_.spec.Arith.sub [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
