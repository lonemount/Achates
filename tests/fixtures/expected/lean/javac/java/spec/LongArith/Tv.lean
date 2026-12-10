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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArith#add(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArith#mul(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArith#neg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongArith#sub(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArith#add(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArith#mul(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArith#neg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongArith#sub(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArith#add(JJ)J"

achates_tv_active_leaf "active:spec.LongArith#add(JJ)J:0" ["spec.LongArith#add(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArith#add(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArith#add(JJ)J:0") "spec.LongArith#add(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArith#add(JJ)J") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArith#add(JJ)J" (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArith#add(JJ)J" (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArith#add(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArith#add(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArith#add(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0") "spec.LongArith#add(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#add(JJ)J:0") "spec.LongArith#add(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongArith#add(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArith#mul(JJ)J"

achates_tv_active_leaf "active:spec.LongArith#mul(JJ)J:0" ["spec.LongArith#mul(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0") "spec.LongArith#mul(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArith#mul(JJ)J") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArith#mul(JJ)J" (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArith#mul(JJ)J" (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArith#mul(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArith#mul(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArith#mul(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0") "spec.LongArith#mul(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#mul(JJ)J:0") "spec.LongArith#mul(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongArith#mul(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArith#neg(J)J"

achates_tv_active_leaf "active:spec.LongArith#neg(J)J:0" ["spec.LongArith#neg(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArith#neg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArith#neg(J)J:0") "spec.LongArith#neg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArith#neg(J)J") (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#neg(J)J:0") (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArith#neg(J)J" (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArith#neg(J)J" (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArith#neg(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArith#neg(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArith#neg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#neg(J)J:0") "spec.LongArith#neg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#neg(J)J:0") (achates_tv_active% "active:spec.LongArith#neg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#neg(J)J:0") "spec.LongArith#neg(J)J"

achates_tv_words _root_.Ir.doc "spec.LongArith#neg(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongArith#sub(JJ)J"

achates_tv_active_leaf "active:spec.LongArith#sub(JJ)J:0" ["spec.LongArith#sub(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0") "spec.LongArith#sub(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongArith#sub(JJ)J") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongArith#sub(JJ)J" (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongArith#sub(JJ)J" (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongArith#sub(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongArith#sub(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongArith#sub(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0") "spec.LongArith#sub(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongArith#sub(JJ)J:0") "spec.LongArith#sub(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongArith#sub(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArith#add(JJ)J" _root_.spec.LongArith.add

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArith#mul(JJ)J" _root_.spec.LongArith.mul

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArith#neg(J)J" _root_.spec.LongArith.neg

achates_tv_scalar_entry _root_.Ir.doc "spec.LongArith#sub(JJ)J" _root_.spec.LongArith.sub

-- tv-method: "spec.LongArith#add(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArith.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArith#add(JJ)J" _root_.spec.LongArith.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongArith#mul(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArith.mul.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArith#mul(JJ)J" _root_.spec.LongArith.mul [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongArith#neg(J)J"
-- tv-kinds: expr.load,expr.unop,op.lneg,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArith.neg.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArith#neg(J)J" _root_.spec.LongArith.neg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongArith#sub(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lsub,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongArith.sub.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongArith#sub(JJ)J" _root_.spec.LongArith.sub [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
