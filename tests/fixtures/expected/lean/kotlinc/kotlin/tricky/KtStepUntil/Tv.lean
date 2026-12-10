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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_active_leaf "active:tricky.KtStepUntilKt#manualFrom(II)I:0" ["tricky.KtStepUntilKt#manualFrom(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0") "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I" (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I" (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0") "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualFrom(II)I:0") "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_active_leaf "active:tricky.KtStepUntilKt#manualHigh(I)I:0" ["tricky.KtStepUntilKt#manualHigh(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0") "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I" (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I" (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0") "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualHigh(I)I:0") "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_active_leaf "active:tricky.KtStepUntilKt#manualUntil(I)I:0" ["tricky.KtStepUntilKt#manualUntil(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0") "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I" (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I" (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0") "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtStepUntilKt#manualUntil(I)I:0") "tricky.KtStepUntilKt#manualUntil(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtStepUntilKt.manualFrom.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtStepUntilKt.manualFrom.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtStepUntilKt.manualFrom.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtStepUntilKt.manualHigh.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtStepUntilKt.manualHigh.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtStepUntilKt.manualHigh.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtStepUntilKt.manualUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtStepUntilKt.manualUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtStepUntilKt.manualUntil.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I" _root_.tricky.KtStepUntilKt.manualFrom

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I" _root_.tricky.KtStepUntilKt.manualHigh

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I" _root_.tricky.KtStepUntilKt.manualUntil

-- tv-method: "tricky.KtStepUntilKt#manualFrom(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtStepUntilKt.manualFrom.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtStepUntilKt#manualFrom(II)I" _root_.tricky.KtStepUntilKt.manualFrom [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtStepUntilKt#manualHigh(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtStepUntilKt.manualHigh.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtStepUntilKt#manualHigh(I)I" _root_.tricky.KtStepUntilKt.manualHigh [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtStepUntilKt#manualUntil(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmple,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtStepUntilKt.manualUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtStepUntilKt#manualUntil(I)I" _root_.tricky.KtStepUntilKt.manualUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
