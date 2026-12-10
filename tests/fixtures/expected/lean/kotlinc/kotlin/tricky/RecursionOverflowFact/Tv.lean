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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_active_leaf "active:tricky.RecursionOverflowFactKt#factInt(I)I:0" ["tricky.RecursionOverflowFactKt#factInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0") "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0") "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factInt(I)I:0") "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_active_leaf "active:tricky.RecursionOverflowFactKt#factLong(I)J:0" ["tricky.RecursionOverflowFactKt#factLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0") "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0") "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLong(I)J:0") "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_active_leaf "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0" ["tricky.RecursionOverflowFactKt#factLongArg(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0") "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0") "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factLongArg(J)J:0") "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_words _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_active_leaf "active:tricky.RecursionOverflowFactKt#factSat(I)I:0" ["tricky.RecursionOverflowFactKt#factSat(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0") "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I" (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0") "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionOverflowFactKt#factSat(I)I:0") "tricky.RecursionOverflowFactKt#factSat(I)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factInt "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionOverflowFactKt.factInt
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factInt
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factLong "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionOverflowFactKt.factLong
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factLong
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factLongArg "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionOverflowFactKt.factLongArg
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factLongArg
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factSat "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionOverflowFactKt.factSat
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionOverflowFactKt.factSat

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionOverflowFactKt.factInt "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.tricky.RecursionOverflowFactKt.factLong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionOverflowFactKt.factLongArg "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.tricky.RecursionOverflowFactKt.factSat "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I" _root_.tricky.RecursionOverflowFactKt.factInt

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J" _root_.tricky.RecursionOverflowFactKt.factLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J" _root_.tricky.RecursionOverflowFactKt.factLongArg

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I" _root_.tricky.RecursionOverflowFactKt.factSat

-- tv-method: "tricky.RecursionOverflowFactKt#factInt(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionOverflowFactKt.factInt.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionOverflowFactKt#factInt(I)I" _root_.tricky.RecursionOverflowFactKt.factInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionOverflowFactKt#factLong(I)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmple,op.isub,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.RecursionOverflowFactKt.factLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLong(I)J" _root_.tricky.RecursionOverflowFactKt.factLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionOverflowFactKt#factLongArg(J)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,op.lmul,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.RecursionOverflowFactKt.factLongArg.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionOverflowFactKt#factLongArg(J)J" _root_.tricky.RecursionOverflowFactKt.factLongArg [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionOverflowFactKt#factSat(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.idiv,op.imul,op.isub,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionOverflowFactKt.factSat.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionOverflowFactKt#factSat(I)I" _root_.tricky.RecursionOverflowFactKt.factSat [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
