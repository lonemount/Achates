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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_active_leaf "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0" ["spec.SwitchDefaultOnly#defaultBreak(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0") "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0") "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#defaultBreak(I)I:0") "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_active_leaf "active:spec.SwitchDefaultOnly#divSelector(II)I:0" ["spec.SwitchDefaultOnly#divSelector(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0") "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0") "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#divSelector(II)I:0") "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_words _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_active_leaf "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0" ["spec.SwitchDefaultOnly#onlyDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0") "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0") "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#onlyDefault(I)I:0") "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_active_leaf "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0" ["spec.SwitchDefaultOnly#selectorSideEffect(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0") "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I" (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_route_record _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0") "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.SwitchDefaultOnly#selectorSideEffect(I)I:0") "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_words _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I" _root_.spec.SwitchDefaultOnly.defaultBreak

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I" _root_.spec.SwitchDefaultOnly.divSelector

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I" _root_.spec.SwitchDefaultOnly.onlyDefault

achates_tv_scalar_entry _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I" _root_.spec.SwitchDefaultOnly.selectorSideEffect

-- tv-method: "spec.SwitchDefaultOnly#defaultBreak(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchDefaultOnly.defaultBreak.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchDefaultOnly#defaultBreak(I)I" _root_.spec.SwitchDefaultOnly.defaultBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchDefaultOnly#divSelector(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchDefaultOnly.divSelector.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchDefaultOnly#divSelector(II)I" _root_.spec.SwitchDefaultOnly.divSelector [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchDefaultOnly#onlyDefault(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchDefaultOnly.onlyDefault.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchDefaultOnly#onlyDefault(I)I" _root_.spec.SwitchDefaultOnly.onlyDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.SwitchDefaultOnly#selectorSideEffect(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.SwitchDefaultOnly.selectorSideEffect.tv : _root_.Sem.tv _root_.Ir.doc "spec.SwitchDefaultOnly#selectorSideEffect(I)I" _root_.spec.SwitchDefaultOnly.selectorSideEffect [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
