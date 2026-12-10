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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArithKt#add(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArithKt#mul(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArithKt#neg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArithKt#sub(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArithKt#add(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArithKt#mul(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArithKt#neg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArithKt#sub(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArithKt#add(JJ)J"

achates_tv_active_leaf "active:spec.LongArithKt#add(JJ)J:0" ["spec.LongArithKt#add(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0") "spec.LongArithKt#add(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArithKt#add(JJ)J") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArithKt#add(JJ)J" (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArithKt#add(JJ)J" (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArithKt#add(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArithKt#add(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArithKt#add(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0") "spec.LongArithKt#add(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#add(JJ)J:0") "spec.LongArithKt#add(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongArithKt#add(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArithKt#mul(JJ)J"

achates_tv_active_leaf "active:spec.LongArithKt#mul(JJ)J:0" ["spec.LongArithKt#mul(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0") "spec.LongArithKt#mul(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArithKt#mul(JJ)J") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArithKt#mul(JJ)J" (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArithKt#mul(JJ)J" (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArithKt#mul(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArithKt#mul(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArithKt#mul(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0") "spec.LongArithKt#mul(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#mul(JJ)J:0") "spec.LongArithKt#mul(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongArithKt#mul(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArithKt#neg(J)J"

achates_tv_active_leaf "active:spec.LongArithKt#neg(J)J:0" ["spec.LongArithKt#neg(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0") "spec.LongArithKt#neg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArithKt#neg(J)J") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArithKt#neg(J)J" (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArithKt#neg(J)J" (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArithKt#neg(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArithKt#neg(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArithKt#neg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0") "spec.LongArithKt#neg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#neg(J)J:0") "spec.LongArithKt#neg(J)J"

achates_tv_words _root_.Ir.doc "spec.LongArithKt#neg(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArithKt#sub(JJ)J"

achates_tv_active_leaf "active:spec.LongArithKt#sub(JJ)J:0" ["spec.LongArithKt#sub(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0") "spec.LongArithKt#sub(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArithKt#sub(JJ)J") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArithKt#sub(JJ)J" (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArithKt#sub(JJ)J" (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArithKt#sub(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArithKt#sub(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArithKt#sub(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0") "spec.LongArithKt#sub(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArithKt#sub(JJ)J:0") "spec.LongArithKt#sub(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongArithKt#sub(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArithKt#add(JJ)J" _root_.spec.LongArithKt.add

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArithKt#mul(JJ)J" _root_.spec.LongArithKt.mul

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArithKt#neg(J)J" _root_.spec.LongArithKt.neg

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArithKt#sub(JJ)J" _root_.spec.LongArithKt.sub

-- tv-method: "spec.LongArithKt#add(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArithKt.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArithKt#add(JJ)J" _root_.spec.LongArithKt.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongArithKt#mul(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArithKt.mul.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArithKt#mul(JJ)J" _root_.spec.LongArithKt.mul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongArithKt#neg(J)J"
-- tv-kinds: expr.load,expr.unop,op.lneg,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArithKt.neg.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArithKt#neg(J)J" _root_.spec.LongArithKt.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongArithKt#sub(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArithKt.sub.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArithKt#sub(JJ)J" _root_.spec.LongArithKt.sub [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
