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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SharedExit#allToDefault(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SharedExit#defaultIsCase(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SharedExit#allToDefault(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SharedExit#defaultIsCase(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SharedExit#allToDefault(I)I"

achates_tv_active_leaf "active:review.SharedExit#allToDefault(I)I:0" ["review.SharedExit#allToDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0") "review.SharedExit#allToDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SharedExit#allToDefault(I)I") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SharedExit#allToDefault(I)I" (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SharedExit#allToDefault(I)I" (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SharedExit#allToDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SharedExit#allToDefault(I)I"

achates_tv_route_record _root_.Ir.doc "review.SharedExit#allToDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0") "review.SharedExit#allToDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#allToDefault(I)I:0") "review.SharedExit#allToDefault(I)I"

achates_tv_words _root_.Ir.doc "review.SharedExit#allToDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I"

achates_tv_active_leaf "active:review.SharedExit#defaultIsCase(I)I:0" ["review.SharedExit#defaultIsCase(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0") "review.SharedExit#defaultIsCase(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I" (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I" (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_reads _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I"

achates_tv_route_record _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0") "review.SharedExit#defaultIsCase(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#defaultIsCase(I)I:0") "review.SharedExit#defaultIsCase(I)I"

achates_tv_words _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I"

achates_tv_activation_root _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_active_leaf "active:review.SharedExit#exitsToTwoLevels(II)I:0" ["review.SharedExit#exitsToTwoLevels(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0") "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I" (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I" (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_route_record _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0") "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#exitsToTwoLevels(II)I:0") "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_words _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_active_leaf "active:review.SharedExit#loopInSwitchArm(II)I:0" ["review.SharedExit#loopInSwitchArm(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0") "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I" (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I" (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_route_record _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0") "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#loopInSwitchArm(II)I:0") "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_words _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I"

achates_tv_activation_root _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_active_leaf "active:review.SharedExit#twoLoopsOneExit(II)I:0" ["review.SharedExit#twoLoopsOneExit(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0") "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I" (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I" (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_reads _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_route_record _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0") "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.SharedExit#twoLoopsOneExit(II)I:0") "review.SharedExit#twoLoopsOneExit(II)I"

achates_tv_words _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.exitsToTwoLevels.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SharedExit.exitsToTwoLevels.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.exitsToTwoLevels.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.exitsToTwoLevels.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SharedExit.exitsToTwoLevels.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.exitsToTwoLevels.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.loopInSwitchArm.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SharedExit.loopInSwitchArm.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.loopInSwitchArm.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.twoLoopsOneExit.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SharedExit.twoLoopsOneExit.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.twoLoopsOneExit.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.twoLoopsOneExit.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.SharedExit.twoLoopsOneExit.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.SharedExit.twoLoopsOneExit.loop2

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.SharedExit#allToDefault(I)I" _root_.review.SharedExit.allToDefault

achates_tv_scalar_entry _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I" _root_.review.SharedExit.defaultIsCase

achates_tv_scalar_entry _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I" _root_.review.SharedExit.exitsToTwoLevels

achates_tv_scalar_entry _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I" _root_.review.SharedExit.loopInSwitchArm

achates_tv_scalar_entry _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I" _root_.review.SharedExit.twoLoopsOneExit

-- tv-method: "review.SharedExit#allToDefault(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SharedExit.allToDefault.tv : _root_.Sem.tv _root_.Ir.doc "review.SharedExit#allToDefault(I)I" _root_.review.SharedExit.allToDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SharedExit#defaultIsCase(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SharedExit.defaultIsCase.tv : _root_.Sem.tv _root_.Ir.doc "review.SharedExit#defaultIsCase(I)I" _root_.review.SharedExit.defaultIsCase [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SharedExit#exitsToTwoLevels(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.break,stmt.continue,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.SharedExit.exitsToTwoLevels.tv : _root_.Sem.tv _root_.Ir.doc "review.SharedExit#exitsToTwoLevels(II)I" _root_.review.SharedExit.exitsToTwoLevels [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SharedExit#loopInSwitchArm(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem review.SharedExit.loopInSwitchArm.tv : _root_.Sem.tv _root_.Ir.doc "review.SharedExit#loopInSwitchArm(II)I" _root_.review.SharedExit.loopInSwitchArm [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.SharedExit#twoLoopsOneExit(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.SharedExit.twoLoopsOneExit.tv : _root_.Sem.tv _root_.Ir.doc "review.SharedExit#twoLoopsOneExit(II)I" _root_.review.SharedExit.twoLoopsOneExit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
