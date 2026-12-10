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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesPackageCapture#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesPackageCapture#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesPackageCapture#add(II)I"

achates_tv_active_leaf "active:spec.NamesPackageCapture#add(II)I:0" ["spec.NamesPackageCapture#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0") "spec.NamesPackageCapture#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesPackageCapture#add(II)I") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesPackageCapture#add(II)I" (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesPackageCapture#add(II)I" (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesPackageCapture#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesPackageCapture#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesPackageCapture#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0") "spec.NamesPackageCapture#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesPackageCapture#add(II)I:0") "spec.NamesPackageCapture#add(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesPackageCapture#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_active_leaf "active:spec.spec.NamesPackageCapture#add(II)I:0" ["spec.spec.NamesPackageCapture#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0") "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I" (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I" (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0") "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#add(II)I:0") "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_words _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_active_leaf "active:spec.spec.NamesPackageCapture#twice(I)I:0" ["spec.spec.NamesPackageCapture#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0") "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I" (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I" (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_route_record _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0") "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.NamesPackageCapture#twice(I)I:0") "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_words _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_active_leaf "active:spec.spec.spec.NamesPackageCapture#add(II)I:0" ["spec.spec.spec.NamesPackageCapture#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0") "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I" (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I" (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_route_record _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0") "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.spec.spec.NamesPackageCapture#add(II)I:0") "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_words _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesPackageCapture#add(II)I" _root_.spec.NamesPackageCapture.add

achates_tv_scalar_entry _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I" _root_.spec.spec.NamesPackageCapture.add

achates_tv_scalar_entry _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I" _root_.spec.spec.NamesPackageCapture.twice

achates_tv_scalar_entry _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I" _root_.spec.spec.spec.NamesPackageCapture.add

-- tv-method: "spec.NamesPackageCapture#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesPackageCapture.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesPackageCapture#add(II)I" _root_.spec.NamesPackageCapture.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.spec.NamesPackageCapture#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.spec.NamesPackageCapture.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.spec.NamesPackageCapture#add(II)I" _root_.spec.spec.NamesPackageCapture.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.spec.NamesPackageCapture#twice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.spec.NamesPackageCapture.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.spec.NamesPackageCapture#twice(I)I" _root_.spec.spec.NamesPackageCapture.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.spec.spec.NamesPackageCapture#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.spec.spec.NamesPackageCapture.add.tv : _root_.Sem.tv _root_.Ir.doc "spec.spec.spec.NamesPackageCapture#add(II)I" _root_.spec.spec.spec.NamesPackageCapture.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
