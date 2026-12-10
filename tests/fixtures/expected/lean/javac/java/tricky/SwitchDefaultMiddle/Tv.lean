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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_active_leaf "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0" ["tricky.SwitchDefaultMiddle#defaultFirst(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0") "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I" (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I" (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0") "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultFirst(I)I:0") "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_active_leaf "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0" ["tricky.SwitchDefaultMiddle#defaultMiddle(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0") "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I" (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I" (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0") "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddle(I)I:0") "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_active_leaf "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0" ["tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0") "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I" (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I" (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0") "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I:0") "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I" _root_.tricky.SwitchDefaultMiddle.defaultFirst

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I" _root_.tricky.SwitchDefaultMiddle.defaultMiddle

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I" _root_.tricky.SwitchDefaultMiddle.defaultMiddleFall

-- tv-method: "tricky.SwitchDefaultMiddle#defaultFirst(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDefaultMiddle.defaultFirst.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultFirst(I)I" _root_.tricky.SwitchDefaultMiddle.defaultFirst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDefaultMiddle#defaultMiddle(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDefaultMiddle.defaultMiddle.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddle(I)I" _root_.tricky.SwitchDefaultMiddle.defaultMiddle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDefaultMiddle.defaultMiddleFall.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDefaultMiddle#defaultMiddleFall(I)I" _root_.tricky.SwitchDefaultMiddle.defaultMiddleFall [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
