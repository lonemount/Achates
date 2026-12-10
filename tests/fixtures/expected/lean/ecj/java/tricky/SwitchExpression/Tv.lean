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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchExpression#arrows(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchExpression#asLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchExpression#arrows(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchExpression#asLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I"

achates_tv_active_leaf "active:tricky.SwitchExpression#arrows(I)I:0" ["tricky.SwitchExpression#arrows(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0") "tricky.SwitchExpression#arrows(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I" (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I" (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0") "tricky.SwitchExpression#arrows(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#arrows(I)I:0") "tricky.SwitchExpression#arrows(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J"

achates_tv_active_leaf "active:tricky.SwitchExpression#asLong(I)J:0" ["tricky.SwitchExpression#asLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0") "tricky.SwitchExpression#asLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J" (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J" (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0") "tricky.SwitchExpression#asLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#asLong(I)J:0") "tricky.SwitchExpression#asLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_active_leaf "active:tricky.SwitchExpression#nestedExpression(II)I:0" ["tricky.SwitchExpression#nestedExpression(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0") "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I" (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I" (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0") "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#nestedExpression(II)I:0") "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_active_leaf "active:tricky.SwitchExpression#oldStyleYield(I)I:0" ["tricky.SwitchExpression#oldStyleYield(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0") "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I" (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I" (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0") "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#oldStyleYield(I)I:0") "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_active_leaf "active:tricky.SwitchExpression#operandOfSum(I)I:0" ["tricky.SwitchExpression#operandOfSum(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0") "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I" (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I" (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0") "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchExpression#operandOfSum(I)I:0") "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I" _root_.tricky.SwitchExpression.arrows

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J" _root_.tricky.SwitchExpression.asLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I" _root_.tricky.SwitchExpression.nestedExpression

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I" _root_.tricky.SwitchExpression.oldStyleYield

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I" _root_.tricky.SwitchExpression.operandOfSum

-- tv-method: "tricky.SwitchExpression#arrows(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchExpression.arrows.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchExpression#arrows(I)I" _root_.tricky.SwitchExpression.arrows [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchExpression#asLong(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.assign,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.SwitchExpression.asLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchExpression#asLong(I)J" _root_.tricky.SwitchExpression.asLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchExpression#nestedExpression(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchExpression.nestedExpression.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchExpression#nestedExpression(II)I" _root_.tricky.SwitchExpression.nestedExpression [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchExpression#oldStyleYield(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchExpression.oldStyleYield.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchExpression#oldStyleYield(I)I" _root_.tricky.SwitchExpression.oldStyleYield [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchExpression#operandOfSum(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchExpression.operandOfSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchExpression#operandOfSum(I)I" _root_.tricky.SwitchExpression.operandOfSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
