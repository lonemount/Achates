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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionFibBounded#fib(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionFibBounded#fib(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I"

achates_tv_active_leaf "active:tricky.RecursionFibBounded#fib(I)I:0" ["tricky.RecursionFibBounded#fib(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0") "tricky.RecursionFibBounded#fib(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I" (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I" (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0") "tricky.RecursionFibBounded#fib(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fib(I)I:0") "tricky.RecursionFibBounded#fib(I)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_active_leaf "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0" ["tricky.RecursionFibBounded#fibAcc(IJJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J" (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J" (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibAcc(IJJ)J:0") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_words _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_active_leaf "active:tricky.RecursionFibBounded#fibFuel(II)I:0" ["tricky.RecursionFibBounded#fibFuel(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0") "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I" (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I" (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0") "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibFuel(II)I:0") "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_words _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_activation_edge _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J" "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_activation_reach _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J" "tricky.RecursionFibBounded#fibLong(I)J" "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_active_leaf "active:tricky.RecursionFibBounded#fibLong(I)J:0" ["tricky.RecursionFibBounded#fibAcc(IJJ)J", "tricky.RecursionFibBounded#fibLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") 0

achates_tv_order_key (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") 1

achates_tv_order_merge (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") 0 2

achates_tv_order (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_reached_member (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J" (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J" (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") "tricky.RecursionFibBounded#fibAcc(IJJ)J"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.RecursionFibBounded#fibLong(I)J:0") "tricky.RecursionFibBounded#fibLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionFibBounded.fib "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionFibBounded.fib
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionFibBounded.fib
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionFibBounded.fibAcc "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionFibBounded.fibAcc
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionFibBounded.fibAcc
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionFibBounded.fibFuel "method"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.RecursionFibBounded.fibFuel
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.RecursionFibBounded.fibFuel

achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method0") _root_.tricky.RecursionFibBounded.fib "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method1") _root_.tricky.RecursionFibBounded.fibAcc "scalar"
achates_tv_forward_target (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "#method2") _root_.tricky.RecursionFibBounded.fibFuel "scalar"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I" _root_.tricky.RecursionFibBounded.fib

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J" _root_.tricky.RecursionFibBounded.fibAcc

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I" _root_.tricky.RecursionFibBounded.fibFuel

achates_tv_scalar_entry _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J" _root_.tricky.RecursionFibBounded.fibLong

-- tv-method: "tricky.RecursionFibBounded#fib(I)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionFibBounded.fib.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionFibBounded#fib(I)I" _root_.tricky.RecursionFibBounded.fib [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionFibBounded#fibAcc(IJJ)J"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.isub,op.ladd,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.RecursionFibBounded.fibAcc.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionFibBounded#fibAcc(IJJ)J" _root_.tricky.RecursionFibBounded.fibAcc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionFibBounded#fibFuel(II)I"
-- tv-kinds: call.recursive,call.static,cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.RecursionFibBounded.fibFuel.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionFibBounded#fibFuel(II)I" _root_.tricky.RecursionFibBounded.fibFuel [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.RecursionFibBounded#fibLong(I)J"
-- tv-kinds: call.static,expr.const,expr.load,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.RecursionFibBounded.fibLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.RecursionFibBounded#fibLong(I)J" _root_.tricky.RecursionFibBounded.fibLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
