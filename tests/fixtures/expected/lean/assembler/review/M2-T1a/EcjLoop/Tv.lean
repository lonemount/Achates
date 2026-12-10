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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EcjLoop#bottomTest(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EcjLoop#ecjWhile(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EcjLoop#headerFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EcjLoop#twoBackEdges(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.EcjLoop#zHeader(ZI)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EcjLoop#bottomTest(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EcjLoop#ecjWhile(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EcjLoop#headerFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EcjLoop#twoBackEdges(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.EcjLoop#zHeader(ZI)Z"

achates_tv_activation_root _root_.Ir.doc "review.EcjLoop#bottomTest(I)I"

achates_tv_active_leaf "active:review.EcjLoop#bottomTest(I)I:0" ["review.EcjLoop#bottomTest(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0") "review.EcjLoop#bottomTest(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EcjLoop#bottomTest(I)I") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EcjLoop#bottomTest(I)I" (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EcjLoop#bottomTest(I)I" (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EcjLoop#bottomTest(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EcjLoop#bottomTest(I)I"

achates_tv_route_record _root_.Ir.doc "review.EcjLoop#bottomTest(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0") "review.EcjLoop#bottomTest(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#bottomTest(I)I:0") "review.EcjLoop#bottomTest(I)I"

achates_tv_words _root_.Ir.doc "review.EcjLoop#bottomTest(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I"

achates_tv_active_leaf "active:review.EcjLoop#ecjWhile(I)I:0" ["review.EcjLoop#ecjWhile(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0") "review.EcjLoop#ecjWhile(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I" (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I" (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I"

achates_tv_route_record _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0") "review.EcjLoop#ecjWhile(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#ecjWhile(I)I:0") "review.EcjLoop#ecjWhile(I)I"

achates_tv_words _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EcjLoop#headerFirst(I)I"

achates_tv_active_leaf "active:review.EcjLoop#headerFirst(I)I:0" ["review.EcjLoop#headerFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0") "review.EcjLoop#headerFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EcjLoop#headerFirst(I)I") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EcjLoop#headerFirst(I)I" (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EcjLoop#headerFirst(I)I" (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EcjLoop#headerFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EcjLoop#headerFirst(I)I"

achates_tv_route_record _root_.Ir.doc "review.EcjLoop#headerFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0") "review.EcjLoop#headerFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#headerFirst(I)I:0") "review.EcjLoop#headerFirst(I)I"

achates_tv_words _root_.Ir.doc "review.EcjLoop#headerFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I"

achates_tv_active_leaf "active:review.EcjLoop#twoBackEdges(I)I:0" ["review.EcjLoop#twoBackEdges(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0") "review.EcjLoop#twoBackEdges(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I" (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I" (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_reads _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I"

achates_tv_route_record _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0") "review.EcjLoop#twoBackEdges(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#twoBackEdges(I)I:0") "review.EcjLoop#twoBackEdges(I)I"

achates_tv_words _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I"

achates_tv_activation_root _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z"

achates_tv_active_leaf "active:review.EcjLoop#zHeader(ZI)Z:0" ["review.EcjLoop#zHeader(ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0") "review.EcjLoop#zHeader(ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z" (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z" (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_reads _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z"

achates_tv_route_record _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0") "review.EcjLoop#zHeader(ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.EcjLoop#zHeader(ZI)Z:0") "review.EcjLoop#zHeader(ZI)Z"

achates_tv_words _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.bottomTest.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EcjLoop.bottomTest.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.bottomTest.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.ecjWhile.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EcjLoop.ecjWhile.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.ecjWhile.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.headerFirst.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EcjLoop.headerFirst.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.headerFirst.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.twoBackEdges.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EcjLoop.twoBackEdges.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.twoBackEdges.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.zHeader.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.EcjLoop.zHeader.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.EcjLoop.zHeader.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.EcjLoop#bottomTest(I)I" _root_.review.EcjLoop.bottomTest

achates_tv_scalar_entry _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I" _root_.review.EcjLoop.ecjWhile

achates_tv_scalar_entry _root_.Ir.doc "review.EcjLoop#headerFirst(I)I" _root_.review.EcjLoop.headerFirst

achates_tv_scalar_entry _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I" _root_.review.EcjLoop.twoBackEdges

achates_tv_scalar_entry _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z" _root_.review.EcjLoop.zHeader

-- tv-method: "review.EcjLoop#bottomTest(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EcjLoop.bottomTest.tv : _root_.Sem.tv _root_.Ir.doc "review.EcjLoop#bottomTest(I)I" _root_.review.EcjLoop.bottomTest [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EcjLoop#ecjWhile(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EcjLoop.ecjWhile.tv : _root_.Sem.tv _root_.Ir.doc "review.EcjLoop#ecjWhile(I)I" _root_.review.EcjLoop.ecjWhile [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EcjLoop#headerFirst(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EcjLoop.headerFirst.tv : _root_.Sem.tv _root_.Ir.doc "review.EcjLoop#headerFirst(I)I" _root_.review.EcjLoop.headerFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EcjLoop#twoBackEdges(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmple,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.EcjLoop.twoBackEdges.tv : _root_.Sem.tv _root_.Ir.doc "review.EcjLoop#twoBackEdges(I)I" _root_.review.EcjLoop.twoBackEdges [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.EcjLoop#zHeader(ZI)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmple,op.ixor,op.ofBool,op.toBool,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.EcjLoop.zHeader.tv : _root_.Sem.tv _root_.Ir.doc "review.EcjLoop#zHeader(ZI)Z" _root_.review.EcjLoop.zHeader [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
