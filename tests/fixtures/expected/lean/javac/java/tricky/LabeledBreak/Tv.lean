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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreak#countUntil(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreak#countUntil(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreak#countUntil(I)I:0" ["tricky.LabeledBreak#countUntil(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0") "tricky.LabeledBreak#countUntil(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I" (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I" (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0") "tricky.LabeledBreak#countUntil(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#countUntil(I)I:0") "tricky.LabeledBreak#countUntil(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreak#firstProduct(I)I:0" ["tricky.LabeledBreak#firstProduct(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0") "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I" (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I" (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0") "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#firstProduct(I)I:0") "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreak#labeledBlock(I)I:0" ["tricky.LabeledBreak#labeledBlock(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0") "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I" (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I" (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0") "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#labeledBlock(I)I:0") "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_active_leaf "active:tricky.LabeledBreak#threeDeep(J)J:0" ["tricky.LabeledBreak#threeDeep(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0") "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J" (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J" (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0") "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#threeDeep(J)J:0") "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreak#whileOuter(I)I:0" ["tricky.LabeledBreak#whileOuter(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0") "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I" (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I" (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0") "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreak#whileOuter(I)I:0") "tricky.LabeledBreak#whileOuter(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.countUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.countUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.countUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.countUntil.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.countUntil.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.countUntil.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.firstProduct.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.firstProduct.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.firstProduct.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.firstProduct.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.firstProduct.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.firstProduct.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.threeDeep.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.threeDeep.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.threeDeep.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.threeDeep.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.threeDeep.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.threeDeep.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.threeDeep.loop3 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.threeDeep.loop3
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.threeDeep.loop3
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.whileOuter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.whileOuter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.whileOuter.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.whileOuter.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreak.whileOuter.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreak.whileOuter.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I" _root_.tricky.LabeledBreak.countUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I" _root_.tricky.LabeledBreak.firstProduct

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I" _root_.tricky.LabeledBreak.labeledBlock

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J" _root_.tricky.LabeledBreak.threeDeep

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I" _root_.tricky.LabeledBreak.whileOuter

-- tv-method: "tricky.LabeledBreak#countUntil(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreak.countUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreak#countUntil(I)I" _root_.tricky.LabeledBreak.countUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreak#firstProduct(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreak.firstProduct.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreak#firstProduct(I)I" _root_.tricky.LabeledBreak.firstProduct [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreak#labeledBlock(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreak.labeledBlock.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreak#labeledBlock(I)I" _root_.tricky.LabeledBreak.labeledBlock [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreak#threeDeep(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.icmpge,op.imul,op.ladd,op.lcmp,op.lmul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LabeledBreak.threeDeep.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreak#threeDeep(J)J" _root_.tricky.LabeledBreak.threeDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreak#whileOuter(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreak.whileOuter.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreak#whileOuter(I)I" _root_.tricky.LabeledBreak.whileOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
