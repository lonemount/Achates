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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_active_leaf "active:tricky.LoopInfiniteBounded#countBits(I)I:0" ["tricky.LoopInfiniteBounded#countBits(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0") "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0") "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#countBits(I)I:0") "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_active_leaf "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0" ["tricky.LoopInfiniteBounded#firstBitSet(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0") "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0") "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#firstBitSet(I)I:0") "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_active_leaf "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0" ["tricky.LoopInfiniteBounded#gcdLoop(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0") "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0") "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#gcdLoop(II)I:0") "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_words _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_active_leaf "active:tricky.LoopInfiniteBounded#lastSet(J)J:0" ["tricky.LoopInfiniteBounded#lastSet(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0") "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J" (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J" (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0") "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#lastSet(J)J:0") "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_words _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_active_leaf "active:tricky.LoopInfiniteBounded#searchDown(I)I:0" ["tricky.LoopInfiniteBounded#searchDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0") "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I" (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0") "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopInfiniteBounded#searchDown(I)I:0") "tricky.LoopInfiniteBounded#searchDown(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.countBits.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopInfiniteBounded.countBits.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.countBits.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.firstBitSet.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopInfiniteBounded.firstBitSet.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.firstBitSet.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.gcdLoop.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopInfiniteBounded.gcdLoop.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.gcdLoop.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.lastSet.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopInfiniteBounded.lastSet.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.lastSet.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.searchDown.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopInfiniteBounded.searchDown.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopInfiniteBounded.searchDown.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I" _root_.tricky.LoopInfiniteBounded.countBits

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I" _root_.tricky.LoopInfiniteBounded.firstBitSet

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I" _root_.tricky.LoopInfiniteBounded.gcdLoop

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J" _root_.tricky.LoopInfiniteBounded.lastSet

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I" _root_.tricky.LoopInfiniteBounded.searchDown

-- tv-method: "tricky.LoopInfiniteBounded#countBits(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopInfiniteBounded.countBits.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopInfiniteBounded#countBits(I)I" _root_.tricky.LoopInfiniteBounded.countBits [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopInfiniteBounded#firstBitSet(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpne,op.iushr,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopInfiniteBounded.firstBitSet.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopInfiniteBounded#firstBitSet(I)I" _root_.tricky.LoopInfiniteBounded.firstBitSet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopInfiniteBounded#gcdLoop(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpeq,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopInfiniteBounded.gcdLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopInfiniteBounded#gcdLoop(II)I" _root_.tricky.LoopInfiniteBounded.gcdLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopInfiniteBounded#lastSet(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.icmplt,op.icmpne,op.land,op.lcmp,op.lshr,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopInfiniteBounded.lastSet.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopInfiniteBounded#lastSet(J)J" _root_.tricky.LoopInfiniteBounded.lastSet [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopInfiniteBounded#searchDown(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopInfiniteBounded.searchDown.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopInfiniteBounded#searchDown(I)I" _root_.tricky.LoopInfiniteBounded.searchDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
