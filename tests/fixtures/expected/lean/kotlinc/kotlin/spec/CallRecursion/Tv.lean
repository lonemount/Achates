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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursionKt#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursionKt#pow(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursionKt#sumTo(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursionKt#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursionKt#pow(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursionKt#sumTo(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I"

achates_tv_active_leaf "active:spec.CallRecursionKt#gcd(II)I:0" ["spec.CallRecursionKt#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0") "spec.CallRecursionKt#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I" (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I" (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0") "spec.CallRecursionKt#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcd(II)I:0") "spec.CallRecursionKt#gcd(II)I"

achates_tv_words _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_active_leaf "active:spec.CallRecursionKt#gcdLong(JJ)J:0" ["spec.CallRecursionKt#gcdLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0") "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J" (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J" (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0") "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#gcdLong(JJ)J:0") "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J"

achates_tv_active_leaf "active:spec.CallRecursionKt#pow(JI)J:0" ["spec.CallRecursionKt#pow(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0") "spec.CallRecursionKt#pow(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J" (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J" (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0") "spec.CallRecursionKt#pow(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#pow(JI)J:0") "spec.CallRecursionKt#pow(JI)J"

achates_tv_words _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I"

achates_tv_active_leaf "active:spec.CallRecursionKt#sumTo(I)I:0" ["spec.CallRecursionKt#sumTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0") "spec.CallRecursionKt#sumTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I" (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I" (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0") "spec.CallRecursionKt#sumTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursionKt#sumTo(I)I:0") "spec.CallRecursionKt#sumTo(I)I"

achates_tv_words _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.gcd "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursionKt.gcd
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.gcd
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.gcdLong "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursionKt.gcdLong
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.gcdLong
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.pow "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursionKt.pow
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.pow
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.sumTo "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursionKt.sumTo
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursionKt.sumTo

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.spec.CallRecursionKt.gcd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.spec.CallRecursionKt.gcdLong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.spec.CallRecursionKt.pow "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.spec.CallRecursionKt.sumTo "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I" _root_.spec.CallRecursionKt.gcd

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J" _root_.spec.CallRecursionKt.gcdLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J" _root_.spec.CallRecursionKt.pow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I" _root_.spec.CallRecursionKt.sumTo

-- tv-method: "spec.CallRecursionKt#gcd(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallRecursionKt.gcd.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursionKt#gcd(II)I" _root_.spec.CallRecursionKt.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallRecursionKt#gcdLong(JJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallRecursionKt.gcdLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursionKt#gcdLong(JJ)J" _root_.spec.CallRecursionKt.gcdLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallRecursionKt#pow(JI)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallRecursionKt.pow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursionKt#pow(JI)J" _root_.spec.CallRecursionKt.pow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallRecursionKt#sumTo(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallRecursionKt.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursionKt#sumTo(I)I" _root_.spec.CallRecursionKt.sumTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
