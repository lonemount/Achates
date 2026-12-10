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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Edges#deepEntry(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Edges#deepOperand(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Edges#selfBranch(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Edges#deepEntry(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Edges#deepOperand(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Edges#selfBranch(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Edges#deepEntry(I)I"

achates_tv_active_leaf "active:review.Edges#deepEntry(I)I:0" ["review.Edges#deepEntry(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Edges#deepEntry(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Edges#deepEntry(I)I:0") "review.Edges#deepEntry(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Edges#deepEntry(I)I") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Edges#deepEntry(I)I" (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Edges#deepEntry(I)I" (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Edges#deepEntry(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Edges#deepEntry(I)I"

achates_tv_route_record _root_.Ir.doc "review.Edges#deepEntry(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0") "review.Edges#deepEntry(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepEntry(I)I:0") "review.Edges#deepEntry(I)I"

achates_tv_words _root_.Ir.doc "review.Edges#deepEntry(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Edges#deepOperand(I)I"

achates_tv_active_leaf "active:review.Edges#deepOperand(I)I:0" ["review.Edges#deepOperand(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Edges#deepOperand(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Edges#deepOperand(I)I:0") "review.Edges#deepOperand(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Edges#deepOperand(I)I") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Edges#deepOperand(I)I" (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Edges#deepOperand(I)I" (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Edges#deepOperand(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Edges#deepOperand(I)I"

achates_tv_route_record _root_.Ir.doc "review.Edges#deepOperand(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0") "review.Edges#deepOperand(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#deepOperand(I)I:0") "review.Edges#deepOperand(I)I"

achates_tv_words _root_.Ir.doc "review.Edges#deepOperand(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Edges#selfBranch(I)I"

achates_tv_active_leaf "active:review.Edges#selfBranch(I)I:0" ["review.Edges#selfBranch(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Edges#selfBranch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Edges#selfBranch(I)I:0") "review.Edges#selfBranch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Edges#selfBranch(I)I") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Edges#selfBranch(I)I" (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Edges#selfBranch(I)I" (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Edges#selfBranch(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Edges#selfBranch(I)I"

achates_tv_route_record _root_.Ir.doc "review.Edges#selfBranch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0") "review.Edges#selfBranch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Edges#selfBranch(I)I:0") "review.Edges#selfBranch(I)I"

achates_tv_words _root_.Ir.doc "review.Edges#selfBranch(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Edges.deepEntry.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Edges.deepEntry.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Edges.deepEntry.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Edges.deepOperand.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Edges.deepOperand.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Edges.deepOperand.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Edges.selfBranch.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Edges.selfBranch.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Edges.selfBranch.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Edges#deepEntry(I)I" _root_.review.Edges.deepEntry

achates_tv_scalar_entry _root_.Ir.doc "review.Edges#deepOperand(I)I" _root_.review.Edges.deepOperand

achates_tv_scalar_entry _root_.Ir.doc "review.Edges#selfBranch(I)I" _root_.review.Edges.selfBranch

-- tv-method: "review.Edges#deepEntry(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmple,op.ineg,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Edges.deepEntry.tv : _root_.Sem.tv _root_.Ir.doc "review.Edges#deepEntry(I)I" _root_.review.Edges.deepEntry [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Edges#deepOperand(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpeq,op.icmple,op.ineg,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Edges.deepOperand.tv : _root_.Sem.tv _root_.Ir.doc "review.Edges#deepOperand(I)I" _root_.review.Edges.deepOperand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Edges#selfBranch(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Edges.selfBranch.tv : _root_.Sem.tv _root_.Ir.doc "review.Edges#selfBranch(I)I" _root_.review.Edges.selfBranch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
