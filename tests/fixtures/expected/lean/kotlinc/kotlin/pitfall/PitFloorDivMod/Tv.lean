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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 5

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_active_leaf "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0" ["pitfall.PitFloorDivModKt#floorDivHand(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0") "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0") "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorDivHand(II)I:0") "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_active_leaf "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0" ["pitfall.PitFloorDivModKt#floorModHand(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0") "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0") "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#floorModHand(II)I:0") "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_active_leaf "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0" ["pitfall.PitFloorDivModKt#truncDiv(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0") "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0") "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncDiv(II)I:0") "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_active_leaf "active:pitfall.PitFloorDivModKt#truncRem(II)I:0" ["pitfall.PitFloorDivModKt#truncRem(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0") "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I" (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0") "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitFloorDivModKt#truncRem(II)I:0") "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I" _root_.pitfall.PitFloorDivModKt.floorDivHand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I" _root_.pitfall.PitFloorDivModKt.floorModHand

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I" _root_.pitfall.PitFloorDivModKt.truncDiv

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I" _root_.pitfall.PitFloorDivModKt.truncRem

-- tv-method: "pitfall.PitFloorDivModKt#floorDivHand(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,op.icmpne,op.idiv,op.irem,op.ixor,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitFloorDivModKt.floorDivHand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitFloorDivModKt#floorDivHand(II)I" _root_.pitfall.PitFloorDivModKt.floorDivHand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitFloorDivModKt#floorModHand(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,op.icmpne,op.irem,op.ixor,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitFloorDivModKt.floorModHand.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitFloorDivModKt#floorModHand(II)I" _root_.pitfall.PitFloorDivModKt.floorModHand [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitFloorDivModKt#truncDiv(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitFloorDivModKt.truncDiv.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitFloorDivModKt#truncDiv(II)I" _root_.pitfall.PitFloorDivModKt.truncDiv [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitFloorDivModKt#truncRem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitFloorDivModKt.truncRem.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitFloorDivModKt#truncRem(II)I" _root_.pitfall.PitFloorDivModKt.truncRem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
