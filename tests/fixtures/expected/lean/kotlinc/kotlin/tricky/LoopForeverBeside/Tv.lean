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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopForeverBesideKt#answer()I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopForeverBesideKt#answer()I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I"

achates_tv_active_leaf "active:tricky.LoopForeverBesideKt#answer()I:0" ["tricky.LoopForeverBesideKt#answer()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0") "tricky.LoopForeverBesideKt#answer()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I" (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I" (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0") "tricky.LoopForeverBesideKt#answer()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#answer()I:0") "tricky.LoopForeverBesideKt#answer()I"

achates_tv_words _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_active_leaf "active:tricky.LoopForeverBesideKt#bigConstant()J:0" ["tricky.LoopForeverBesideKt#bigConstant()J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0") "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J" (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J" (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_route_record _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0") "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#bigConstant()J:0") "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_words _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_active_leaf "active:tricky.LoopForeverBesideKt#sumSquares()I:0" ["tricky.LoopForeverBesideKt#sumSquares()I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0") "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I" (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I" (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0") "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopForeverBesideKt#sumSquares()I:0") "tricky.LoopForeverBesideKt#sumSquares()I"

achates_tv_words _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopForeverBesideKt.sumSquares.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopForeverBesideKt.sumSquares.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopForeverBesideKt.sumSquares.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I" _root_.tricky.LoopForeverBesideKt.answer

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J" _root_.tricky.LoopForeverBesideKt.bigConstant

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I" _root_.tricky.LoopForeverBesideKt.sumSquares

-- tv-method: "tricky.LoopForeverBesideKt#answer()I"
-- tv-kinds: expr.const,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopForeverBesideKt.answer.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopForeverBesideKt#answer()I" _root_.tricky.LoopForeverBesideKt.answer [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopForeverBesideKt#bigConstant()J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.assign,stmt.return,type.J
-- tv-covered: yes
theorem tricky.LoopForeverBesideKt.bigConstant.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopForeverBesideKt#bigConstant()J" _root_.tricky.LoopForeverBesideKt.bigConstant [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopForeverBesideKt#sumSquares()I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopForeverBesideKt.sumSquares.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopForeverBesideKt#sumSquares()I" _root_.tricky.LoopForeverBesideKt.sumSquares [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
