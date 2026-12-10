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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursion#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursion#pow(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.CallRecursion#sumTo(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursion#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursion#pow(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.CallRecursion#sumTo(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursion#gcd(II)I"

achates_tv_active_leaf "active:spec.CallRecursion#gcd(II)I:0" ["spec.CallRecursion#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0") "spec.CallRecursion#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursion#gcd(II)I") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursion#gcd(II)I" (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursion#gcd(II)I" (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursion#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursion#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursion#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0") "spec.CallRecursion#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcd(II)I:0") "spec.CallRecursion#gcd(II)I"

achates_tv_words _root_.Ir.doc "spec.CallRecursion#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_active_leaf "active:spec.CallRecursion#gcdLong(JJ)J:0" ["spec.CallRecursion#gcdLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0") "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J" (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J" (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0") "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#gcdLong(JJ)J:0") "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_words _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursion#pow(JI)J"

achates_tv_active_leaf "active:spec.CallRecursion#pow(JI)J:0" ["spec.CallRecursion#pow(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0") "spec.CallRecursion#pow(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursion#pow(JI)J") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursion#pow(JI)J" (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursion#pow(JI)J" (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursion#pow(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursion#pow(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursion#pow(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0") "spec.CallRecursion#pow(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#pow(JI)J:0") "spec.CallRecursion#pow(JI)J"

achates_tv_words _root_.Ir.doc "spec.CallRecursion#pow(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.CallRecursion#sumTo(I)I"

achates_tv_active_leaf "active:spec.CallRecursion#sumTo(I)I:0" ["spec.CallRecursion#sumTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0") "spec.CallRecursion#sumTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.CallRecursion#sumTo(I)I") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.CallRecursion#sumTo(I)I" (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.CallRecursion#sumTo(I)I" (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.CallRecursion#sumTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.CallRecursion#sumTo(I)I"

achates_tv_route_record _root_.Ir.doc "spec.CallRecursion#sumTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0") "spec.CallRecursion#sumTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.CallRecursion#sumTo(I)I:0") "spec.CallRecursion#sumTo(I)I"

achates_tv_words _root_.Ir.doc "spec.CallRecursion#sumTo(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.gcd "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursion.gcd
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.gcd
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.gcdLong "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursion.gcdLong
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.gcdLong
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.pow "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursion.pow
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.pow
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.sumTo "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.spec.CallRecursion.sumTo
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.CallRecursion.sumTo

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.spec.CallRecursion.gcd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.spec.CallRecursion.gcdLong "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.spec.CallRecursion.pow "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method3") _root_.spec.CallRecursion.sumTo "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursion#gcd(II)I" _root_.spec.CallRecursion.gcd

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J" _root_.spec.CallRecursion.gcdLong

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursion#pow(JI)J" _root_.spec.CallRecursion.pow

achates_tv_scalar_entry _root_.Ir.doc "spec.CallRecursion#sumTo(I)I" _root_.spec.CallRecursion.sumTo

-- tv-method: "spec.CallRecursion#gcd(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallRecursion.gcd.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursion#gcd(II)I" _root_.spec.CallRecursion.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallRecursion#gcdLong(JJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallRecursion.gcdLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursion#gcdLong(JJ)J" _root_.spec.CallRecursion.gcdLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallRecursion#pow(JI)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,op.lmul,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.CallRecursion.pow.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursion#pow(JI)J" _root_.spec.CallRecursion.pow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.CallRecursion#sumTo(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.CallRecursion.sumTo.tv : _root_.Sem.tv _root_.Ir.doc "spec.CallRecursion#sumTo(I)I" _root_.spec.CallRecursion.sumTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
