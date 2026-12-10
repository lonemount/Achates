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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsLongKt#chain(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsLongKt#five(JJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsLongKt#chain(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsLongKt#five(JJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J"

achates_tv_active_leaf "active:spec.LocalsLongKt#chain(JJ)J:0" ["spec.LocalsLongKt#chain(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0") "spec.LocalsLongKt#chain(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J" (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J" (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0") "spec.LocalsLongKt#chain(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#chain(JJ)J:0") "spec.LocalsLongKt#chain(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J"

achates_tv_active_leaf "active:spec.LocalsLongKt#five(JJJ)J:0" ["spec.LocalsLongKt#five(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0") "spec.LocalsLongKt#five(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J" (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J" (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0") "spec.LocalsLongKt#five(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#five(JJJ)J:0") "spec.LocalsLongKt#five(JJJ)J"

achates_tv_words _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_active_leaf "active:spec.LocalsLongKt#overwrite(JJ)J:0" ["spec.LocalsLongKt#overwrite(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0") "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J" (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J" (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0") "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsLongKt#overwrite(JJ)J:0") "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J" _root_.spec.LocalsLongKt.chain

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J" _root_.spec.LocalsLongKt.five

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J" _root_.spec.LocalsLongKt.overwrite

-- tv-method: "spec.LocalsLongKt#chain(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.LocalsLongKt.chain.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsLongKt#chain(JJ)J" _root_.spec.LocalsLongKt.chain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsLongKt#five(JJJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem spec.LocalsLongKt.five.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsLongKt#five(JJJ)J" _root_.spec.LocalsLongKt.five [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsLongKt#overwrite(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.ladd,op.lmul,op.lsub,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsLongKt.overwrite.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsLongKt#overwrite(JJ)J" _root_.spec.LocalsLongKt.overwrite [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
