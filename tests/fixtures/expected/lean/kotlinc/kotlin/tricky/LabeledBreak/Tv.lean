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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreakKt#countUntil(I)I:0" ["tricky.LabeledBreakKt#countUntil(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0") "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0") "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#countUntil(I)I:0") "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreakKt#firstProduct(I)I:0" ["tricky.LabeledBreakKt#firstProduct(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0") "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0") "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#firstProduct(I)I:0") "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreakKt#labeledBlock(I)I:0" ["tricky.LabeledBreakKt#labeledBlock(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0") "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0") "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#labeledBlock(I)I:0") "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_active_leaf "active:tricky.LabeledBreakKt#threeDeep(J)J:0" ["tricky.LabeledBreakKt#threeDeep(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0") "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J" (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J" (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0") "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#threeDeep(J)J:0") "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_active_leaf "active:tricky.LabeledBreakKt#whileOuter(I)I:0" ["tricky.LabeledBreakKt#whileOuter(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0") "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I" (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0") "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LabeledBreakKt#whileOuter(I)I:0") "tricky.LabeledBreakKt#whileOuter(I)I"

achates_tv_words _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.countUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.countUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.countUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.countUntil.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.countUntil.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.countUntil.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.firstProduct.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.firstProduct.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.firstProduct.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.firstProduct.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.firstProduct.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.firstProduct.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.threeDeep.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.threeDeep.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.threeDeep.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.threeDeep.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.threeDeep.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.threeDeep.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.threeDeep.loop3 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.threeDeep.loop3
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.threeDeep.loop3
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.whileOuter.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.whileOuter.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.whileOuter.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.whileOuter.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LabeledBreakKt.whileOuter.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LabeledBreakKt.whileOuter.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I" _root_.tricky.LabeledBreakKt.countUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I" _root_.tricky.LabeledBreakKt.firstProduct

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I" _root_.tricky.LabeledBreakKt.labeledBlock

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J" _root_.tricky.LabeledBreakKt.threeDeep

achates_tv_scalar_entry _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I" _root_.tricky.LabeledBreakKt.whileOuter

-- tv-method: "tricky.LabeledBreakKt#countUntil(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreakKt.countUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreakKt#countUntil(I)I" _root_.tricky.LabeledBreakKt.countUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreakKt#firstProduct(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreakKt.firstProduct.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreakKt#firstProduct(I)I" _root_.tricky.LabeledBreakKt.firstProduct [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreakKt#labeledBlock(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreakKt.labeledBlock.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreakKt#labeledBlock(I)I" _root_.tricky.LabeledBreakKt.labeledBlock [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreakKt#threeDeep(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmpeq,op.icmpge,op.imul,op.ladd,op.lcmp,op.lmul,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LabeledBreakKt.threeDeep.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreakKt#threeDeep(J)J" _root_.tricky.LabeledBreakKt.threeDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LabeledBreakKt#whileOuter(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.imul,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LabeledBreakKt.whileOuter.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LabeledBreakKt#whileOuter(I)I" _root_.tricky.LabeledBreakKt.whileOuter [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
