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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Threaded#branchSame(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Threaded#gotoChain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Threaded#trivialCycle(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Threaded#branchSame(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Threaded#gotoChain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Threaded#trivialCycle(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Threaded#branchSame(I)I"

achates_tv_active_leaf "active:review.Threaded#branchSame(I)I:0" ["review.Threaded#branchSame(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Threaded#branchSame(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Threaded#branchSame(I)I:0") "review.Threaded#branchSame(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Threaded#branchSame(I)I") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Threaded#branchSame(I)I" (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Threaded#branchSame(I)I" (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Threaded#branchSame(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Threaded#branchSame(I)I"

achates_tv_route_record _root_.Ir.doc "review.Threaded#branchSame(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0") "review.Threaded#branchSame(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#branchSame(I)I:0") "review.Threaded#branchSame(I)I"

achates_tv_words _root_.Ir.doc "review.Threaded#branchSame(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Threaded#gotoChain(I)I"

achates_tv_active_leaf "active:review.Threaded#gotoChain(I)I:0" ["review.Threaded#gotoChain(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0") "review.Threaded#gotoChain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Threaded#gotoChain(I)I") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Threaded#gotoChain(I)I" (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Threaded#gotoChain(I)I" (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Threaded#gotoChain(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Threaded#gotoChain(I)I"

achates_tv_route_record _root_.Ir.doc "review.Threaded#gotoChain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0") "review.Threaded#gotoChain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#gotoChain(I)I:0") "review.Threaded#gotoChain(I)I"

achates_tv_words _root_.Ir.doc "review.Threaded#gotoChain(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_active_leaf "active:review.Threaded#irreducibleBeforeThreading(I)I:0" ["review.Threaded#irreducibleBeforeThreading(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0") "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I" (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I" (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_route_record _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0") "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#irreducibleBeforeThreading(I)I:0") "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_words _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Threaded#trivialCycle(I)I"

achates_tv_active_leaf "active:review.Threaded#trivialCycle(I)I:0" ["review.Threaded#trivialCycle(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0") "review.Threaded#trivialCycle(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Threaded#trivialCycle(I)I") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Threaded#trivialCycle(I)I" (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Threaded#trivialCycle(I)I" (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Threaded#trivialCycle(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Threaded#trivialCycle(I)I"

achates_tv_route_record _root_.Ir.doc "review.Threaded#trivialCycle(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0") "review.Threaded#trivialCycle(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Threaded#trivialCycle(I)I:0") "review.Threaded#trivialCycle(I)I"

achates_tv_words _root_.Ir.doc "review.Threaded#trivialCycle(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Threaded.gotoChain.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Threaded.gotoChain.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Threaded.gotoChain.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Threaded.irreducibleBeforeThreading.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Threaded.irreducibleBeforeThreading.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Threaded.irreducibleBeforeThreading.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Threaded.trivialCycle.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Threaded.trivialCycle.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Threaded.trivialCycle.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Threaded#branchSame(I)I" _root_.review.Threaded.branchSame

achates_tv_scalar_entry _root_.Ir.doc "review.Threaded#gotoChain(I)I" _root_.review.Threaded.gotoChain

achates_tv_scalar_entry _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I" _root_.review.Threaded.irreducibleBeforeThreading

achates_tv_scalar_entry _root_.Ir.doc "review.Threaded#trivialCycle(I)I" _root_.review.Threaded.trivialCycle

-- tv-method: "review.Threaded#branchSame(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Threaded.branchSame.tv : _root_.Sem.tv _root_.Ir.doc "review.Threaded#branchSame(I)I" _root_.review.Threaded.branchSame [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Threaded#gotoChain(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Threaded.gotoChain.tv : _root_.Sem.tv _root_.Ir.doc "review.Threaded#gotoChain(I)I" _root_.review.Threaded.gotoChain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Threaded#irreducibleBeforeThreading(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Threaded.irreducibleBeforeThreading.tv : _root_.Sem.tv _root_.Ir.doc "review.Threaded#irreducibleBeforeThreading(I)I" _root_.review.Threaded.irreducibleBeforeThreading [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Threaded#trivialCycle(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Threaded.trivialCycle.tv : _root_.Sem.tv _root_.Ir.doc "review.Threaded#trivialCycle(I)I" _root_.review.Threaded.trivialCycle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
