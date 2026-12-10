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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcOkGrand51#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcOkIfc49#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcOkIfc51#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcOkMid51#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcOkSuper49#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.VcOkSuper51#f(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcOkGrand51#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcOkIfc49#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcOkIfc51#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcOkMid51#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcOkSuper49#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.VcOkSuper51#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcOkGrand51#f(I)I"

achates_tv_active_leaf "active:spec.VcOkGrand51#f(I)I:0" ["spec.VcOkGrand51#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0") "spec.VcOkGrand51#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcOkGrand51#f(I)I") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcOkGrand51#f(I)I" (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcOkGrand51#f(I)I" (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VcOkGrand51#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VcOkGrand51#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VcOkGrand51#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0") "spec.VcOkGrand51#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkGrand51#f(I)I:0") "spec.VcOkGrand51#f(I)I"

achates_tv_words _root_.Ir.doc "spec.VcOkGrand51#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcOkIfc49#f(I)I"

achates_tv_active_leaf "active:spec.VcOkIfc49#f(I)I:0" ["spec.VcOkIfc49#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0") "spec.VcOkIfc49#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcOkIfc49#f(I)I") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcOkIfc49#f(I)I" (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcOkIfc49#f(I)I" (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VcOkIfc49#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VcOkIfc49#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VcOkIfc49#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0") "spec.VcOkIfc49#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc49#f(I)I:0") "spec.VcOkIfc49#f(I)I"

achates_tv_words _root_.Ir.doc "spec.VcOkIfc49#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcOkIfc51#f(I)I"

achates_tv_active_leaf "active:spec.VcOkIfc51#f(I)I:0" ["spec.VcOkIfc51#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0") "spec.VcOkIfc51#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcOkIfc51#f(I)I") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcOkIfc51#f(I)I" (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcOkIfc51#f(I)I" (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VcOkIfc51#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VcOkIfc51#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VcOkIfc51#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0") "spec.VcOkIfc51#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkIfc51#f(I)I:0") "spec.VcOkIfc51#f(I)I"

achates_tv_words _root_.Ir.doc "spec.VcOkIfc51#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcOkMid51#f(I)I"

achates_tv_active_leaf "active:spec.VcOkMid51#f(I)I:0" ["spec.VcOkMid51#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0") "spec.VcOkMid51#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcOkMid51#f(I)I") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcOkMid51#f(I)I" (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcOkMid51#f(I)I" (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VcOkMid51#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VcOkMid51#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VcOkMid51#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0") "spec.VcOkMid51#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkMid51#f(I)I:0") "spec.VcOkMid51#f(I)I"

achates_tv_words _root_.Ir.doc "spec.VcOkMid51#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcOkSuper49#f(I)I"

achates_tv_active_leaf "active:spec.VcOkSuper49#f(I)I:0" ["spec.VcOkSuper49#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0") "spec.VcOkSuper49#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcOkSuper49#f(I)I") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcOkSuper49#f(I)I" (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcOkSuper49#f(I)I" (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VcOkSuper49#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VcOkSuper49#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VcOkSuper49#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0") "spec.VcOkSuper49#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper49#f(I)I:0") "spec.VcOkSuper49#f(I)I"

achates_tv_words _root_.Ir.doc "spec.VcOkSuper49#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.VcOkSuper51#f(I)I"

achates_tv_active_leaf "active:spec.VcOkSuper51#f(I)I:0" ["spec.VcOkSuper51#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0") "spec.VcOkSuper51#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.VcOkSuper51#f(I)I") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.VcOkSuper51#f(I)I" (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.VcOkSuper51#f(I)I" (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.VcOkSuper51#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.VcOkSuper51#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.VcOkSuper51#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0") "spec.VcOkSuper51#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.VcOkSuper51#f(I)I:0") "spec.VcOkSuper51#f(I)I"

achates_tv_words _root_.Ir.doc "spec.VcOkSuper51#f(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.VcOkGrand51#f(I)I" _root_.spec.VcOkGrand51.f

achates_tv_scalar_entry _root_.Ir.doc "spec.VcOkIfc49#f(I)I" _root_.spec.VcOkIfc49.f

achates_tv_scalar_entry _root_.Ir.doc "spec.VcOkIfc51#f(I)I" _root_.spec.VcOkIfc51.f

achates_tv_scalar_entry _root_.Ir.doc "spec.VcOkMid51#f(I)I" _root_.spec.VcOkMid51.f

achates_tv_scalar_entry _root_.Ir.doc "spec.VcOkSuper49#f(I)I" _root_.spec.VcOkSuper49.f

achates_tv_scalar_entry _root_.Ir.doc "spec.VcOkSuper51#f(I)I" _root_.spec.VcOkSuper51.f

-- tv-method: "spec.VcOkGrand51#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.VcOkGrand51.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcOkGrand51#f(I)I" _root_.spec.VcOkGrand51.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.VcOkIfc49#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.VcOkIfc49.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcOkIfc49#f(I)I" _root_.spec.VcOkIfc49.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.VcOkIfc51#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.VcOkIfc51.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcOkIfc51#f(I)I" _root_.spec.VcOkIfc51.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.VcOkMid51#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.VcOkMid51.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcOkMid51#f(I)I" _root_.spec.VcOkMid51.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.VcOkSuper49#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.VcOkSuper49.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcOkSuper49#f(I)I" _root_.spec.VcOkSuper49.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.VcOkSuper51#f(I)I"
-- tv-kinds: expr.load,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.VcOkSuper51.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.VcOkSuper51#f(I)I" _root_.spec.VcOkSuper51.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
