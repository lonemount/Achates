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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_active_leaf "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0" ["tricky.KtInlineLocalTwiceKt#branchTwice(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0") "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0") "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#branchTwice(II)I:0") "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_active_leaf "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0" ["tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0") "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0") "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#longTwice(JJ)J:0") "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_active_leaf "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0" ["tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0") "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0") "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#nestedArgument(II)I:0") "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_active_leaf "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0" ["tricky.KtInlineLocalTwiceKt#threeInOne(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0") "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0") "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#threeInOne(II)I:0") "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_active_leaf "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0" ["tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0") "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I" (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0") "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtInlineLocalTwiceKt#twiceInOne(I)I:0") "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I" _root_.tricky.KtInlineLocalTwiceKt.branchTwice

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J" _root_.tricky.KtInlineLocalTwiceKt.longTwice

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I" _root_.tricky.KtInlineLocalTwiceKt.nestedArgument

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I" _root_.tricky.KtInlineLocalTwiceKt.threeInOne

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I" _root_.tricky.KtInlineLocalTwiceKt.twiceInOne

-- tv-method: "tricky.KtInlineLocalTwiceKt#branchTwice(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.iadd,op.icmpge,op.ineg,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineLocalTwiceKt.branchTwice.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#branchTwice(II)I" _root_.tricky.KtInlineLocalTwiceKt.branchTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,op.lmul,op.lushr,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtInlineLocalTwiceKt.longTwice.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#longTwice(JJ)J" _root_.tricky.KtInlineLocalTwiceKt.longTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ishr,op.isub,op.ixor,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineLocalTwiceKt.nestedArgument.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#nestedArgument(II)I" _root_.tricky.KtInlineLocalTwiceKt.nestedArgument [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineLocalTwiceKt#threeInOne(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.ishr,op.isub,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineLocalTwiceKt.threeInOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#threeInOne(II)I" _root_.tricky.KtInlineLocalTwiceKt.threeInOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,op.ishr,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtInlineLocalTwiceKt.twiceInOne.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtInlineLocalTwiceKt#twiceInOne(I)I" _root_.tricky.KtInlineLocalTwiceKt.twiceInOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
