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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ForMultiVar#converge(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ForMultiVar#longSecond(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ForMultiVar#converge(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ForMultiVar#longSecond(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ForMultiVar#converge(I)I"

achates_tv_active_leaf "active:tricky.ForMultiVar#converge(I)I:0" ["tricky.ForMultiVar#converge(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0") "tricky.ForMultiVar#converge(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ForMultiVar#converge(I)I") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ForMultiVar#converge(I)I" (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ForMultiVar#converge(I)I" (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ForMultiVar#converge(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ForMultiVar#converge(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ForMultiVar#converge(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0") "tricky.ForMultiVar#converge(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#converge(I)I:0") "tricky.ForMultiVar#converge(I)I"

achates_tv_words _root_.Ir.doc "tricky.ForMultiVar#converge(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_active_leaf "active:tricky.ForMultiVar#convergeConst(I)I:0" ["tricky.ForMultiVar#convergeConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0") "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I" (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I" (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0") "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#convergeConst(I)I:0") "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_words _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J"

achates_tv_active_leaf "active:tricky.ForMultiVar#longSecond(I)J:0" ["tricky.ForMultiVar#longSecond(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0") "tricky.ForMultiVar#longSecond(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J" (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J" (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0") "tricky.ForMultiVar#longSecond(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#longSecond(I)J:0") "tricky.ForMultiVar#longSecond(I)J"

achates_tv_words _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_active_leaf "active:tricky.ForMultiVar#mixedSteps(I)I:0" ["tricky.ForMultiVar#mixedSteps(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0") "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I" (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I" (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0") "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.ForMultiVar#mixedSteps(I)I:0") "tricky.ForMultiVar#mixedSteps(I)I"

achates_tv_words _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.converge.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ForMultiVar.converge.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.converge.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.convergeConst.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ForMultiVar.convergeConst.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.convergeConst.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.longSecond.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ForMultiVar.longSecond.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.longSecond.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.mixedSteps.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.ForMultiVar.mixedSteps.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.ForMultiVar.mixedSteps.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.ForMultiVar#converge(I)I" _root_.tricky.ForMultiVar.converge

achates_tv_scalar_entry _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I" _root_.tricky.ForMultiVar.convergeConst

achates_tv_scalar_entry _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J" _root_.tricky.ForMultiVar.longSecond

achates_tv_scalar_entry _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I" _root_.tricky.ForMultiVar.mixedSteps

-- tv-method: "tricky.ForMultiVar#converge(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ForMultiVar.converge.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ForMultiVar#converge(I)I" _root_.tricky.ForMultiVar.converge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ForMultiVar#convergeConst(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ForMultiVar.convergeConst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ForMultiVar#convergeConst(I)I" _root_.tricky.ForMultiVar.convergeConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ForMultiVar#longSecond(I)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpge,op.ladd,op.lmul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.ForMultiVar.longSecond.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ForMultiVar#longSecond(I)J" _root_.tricky.ForMultiVar.longSecond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.ForMultiVar#mixedSteps(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.ForMultiVar.mixedSteps.tv : _root_.Sem.tv _root_.Ir.doc "tricky.ForMultiVar#mixedSteps(I)I" _root_.tricky.ForMultiVar.mixedSteps [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
