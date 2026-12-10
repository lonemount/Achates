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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_active_leaf "active:tricky.RecursionGcdKt#gcd(II)I:0" ["tricky.RecursionGcdKt#gcd(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I" (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I" (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcd(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I" "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I" "tricky.RecursionGcdKt#gcdAbs(II)I" "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_active_leaf "active:tricky.RecursionGcdKt#gcdAbs(II)I:0" ["tricky.RecursionGcdKt#gcd(II)I", "tricky.RecursionGcdKt#gcdAbs(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I" (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I" (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdAbs(II)I:0") "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_active_leaf "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0" ["tricky.RecursionGcdKt#gcdLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0") "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J" (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J" (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0") "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#gcdLong(JJ)J:0") "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I" "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I" "tricky.RecursionGcdKt#lcm(II)I" "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_active_leaf "active:tricky.RecursionGcdKt#lcm(II)I:0" ["tricky.RecursionGcdKt#gcd(II)I", "tricky.RecursionGcdKt#lcm(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I" (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I" (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") "tricky.RecursionGcdKt#gcd(II)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionGcdKt#lcm(II)I:0") "tricky.RecursionGcdKt#lcm(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionGcdKt.gcd "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionGcdKt.gcd
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionGcdKt.gcd
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionGcdKt.gcdLong "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionGcdKt.gcdLong
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionGcdKt.gcdLong

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionGcdKt.gcd "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionGcdKt.gcdLong "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I" _root_.tricky.RecursionGcdKt.gcd

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I" _root_.tricky.RecursionGcdKt.gcdAbs

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J" _root_.tricky.RecursionGcdKt.gcdLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I" _root_.tricky.RecursionGcdKt.lcm

-- tv-method: "tricky.RecursionGcdKt#gcd(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionGcdKt.gcd.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionGcdKt#gcd(II)I" _root_.tricky.RecursionGcdKt.gcd [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionGcdKt#gcdAbs(II)I"
-- tv-kinds: call.static,cond.cmp,expr.const,expr.load,expr.unop,op.icmplt,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionGcdKt.gcdAbs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionGcdKt#gcdAbs(II)I" _root_.tricky.RecursionGcdKt.gcdAbs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionGcdKt#gcdLong(JJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.lcmp,op.lrem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.RecursionGcdKt.gcdLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionGcdKt#gcdLong(JJ)J" _root_.tricky.RecursionGcdKt.gcdLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionGcdKt#lcm(II)I"
-- tv-kinds: call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.idiv,op.imul,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionGcdKt.lcm.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionGcdKt#lcm(II)I" _root_.tricky.RecursionGcdKt.lcm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
