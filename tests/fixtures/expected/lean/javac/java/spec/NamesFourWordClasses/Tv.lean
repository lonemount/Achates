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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesFourWordClasses#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.\x53orry#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.\x55nsafeBox#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.\x61xiom#f(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.\x69mplemented_by#f(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.\x75nsafe#f(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesFourWordClasses#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.\x53orry#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.\x55nsafeBox#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.\x61xiom#f(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.\x69mplemented_by#f(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.\x75nsafe#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I"

achates_tv_active_leaf "active:spec.NamesFourWordClasses#plain(I)I:0" ["spec.NamesFourWordClasses#plain(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0") "spec.NamesFourWordClasses#plain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I" (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I" (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0") "spec.NamesFourWordClasses#plain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesFourWordClasses#plain(I)I:0") "spec.NamesFourWordClasses#plain(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.\x53orry#f(II)I"

achates_tv_active_leaf "active:spec.\x53orry#f(II)I:0" ["spec.\x53orry#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.\x53orry#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.\x53orry#f(II)I:0") "spec.\x53orry#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.\x53orry#f(II)I") (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x53orry#f(II)I:0") (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.\x53orry#f(II)I" (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.\x53orry#f(II)I" (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.\x53orry#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.\x53orry#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.\x53orry#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x53orry#f(II)I:0") "spec.\x53orry#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x53orry#f(II)I:0") (achates_tv_active% "active:spec.\x53orry#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x53orry#f(II)I:0") "spec.\x53orry#f(II)I"

achates_tv_words _root_.Ir.doc "spec.\x53orry#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.\x55nsafeBox#f(I)I"

achates_tv_active_leaf "active:spec.\x55nsafeBox#f(I)I:0" ["spec.\x55nsafeBox#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0") "spec.\x55nsafeBox#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.\x55nsafeBox#f(I)I") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.\x55nsafeBox#f(I)I" (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.\x55nsafeBox#f(I)I" (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.\x55nsafeBox#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.\x55nsafeBox#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.\x55nsafeBox#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0") "spec.\x55nsafeBox#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x55nsafeBox#f(I)I:0") "spec.\x55nsafeBox#f(I)I"

achates_tv_words _root_.Ir.doc "spec.\x55nsafeBox#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.\x61xiom#f(I)I"

achates_tv_active_leaf "active:spec.\x61xiom#f(I)I:0" ["spec.\x61xiom#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.\x61xiom#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.\x61xiom#f(I)I:0") "spec.\x61xiom#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.\x61xiom#f(I)I") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.\x61xiom#f(I)I" (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.\x61xiom#f(I)I" (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.\x61xiom#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.\x61xiom#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.\x61xiom#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0") "spec.\x61xiom#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x61xiom#f(I)I:0") "spec.\x61xiom#f(I)I"

achates_tv_words _root_.Ir.doc "spec.\x61xiom#f(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.\x69mplemented_by#f(II)I"

achates_tv_active_leaf "active:spec.\x69mplemented_by#f(II)I:0" ["spec.\x69mplemented_by#f(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0") "spec.\x69mplemented_by#f(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.\x69mplemented_by#f(II)I") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.\x69mplemented_by#f(II)I" (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.\x69mplemented_by#f(II)I" (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.\x69mplemented_by#f(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.\x69mplemented_by#f(II)I"

achates_tv_route_record _root_.Ir.doc "spec.\x69mplemented_by#f(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0") "spec.\x69mplemented_by#f(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x69mplemented_by#f(II)I:0") "spec.\x69mplemented_by#f(II)I"

achates_tv_words _root_.Ir.doc "spec.\x69mplemented_by#f(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.\x75nsafe#f(I)I"

achates_tv_active_leaf "active:spec.\x75nsafe#f(I)I:0" ["spec.\x75nsafe#f(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0") "spec.\x75nsafe#f(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.\x75nsafe#f(I)I") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.\x75nsafe#f(I)I" (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.\x75nsafe#f(I)I" (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.\x75nsafe#f(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.\x75nsafe#f(I)I"

achates_tv_route_record _root_.Ir.doc "spec.\x75nsafe#f(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0") "spec.\x75nsafe#f(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.\x75nsafe#f(I)I:0") "spec.\x75nsafe#f(I)I"

achates_tv_words _root_.Ir.doc "spec.\x75nsafe#f(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I" _root_.spec.NamesFourWordClasses.plain

achates_tv_scalar_entry _root_.Ir.doc "spec.\x53orry#f(II)I" _root_.spec.So_rry.f

achates_tv_scalar_entry _root_.Ir.doc "spec.\x55nsafeBox#f(I)I" _root_.spec.Un_safeBox.f

achates_tv_scalar_entry _root_.Ir.doc "spec.\x61xiom#f(I)I" _root_.spec.ax_iom.f

achates_tv_scalar_entry _root_.Ir.doc "spec.\x69mplemented_by#f(II)I" _root_.spec.im_plemented_by.f

achates_tv_scalar_entry _root_.Ir.doc "spec.\x75nsafe#f(I)I" _root_.spec.un_safe.f

-- tv-method: "spec.NamesFourWordClasses#plain(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesFourWordClasses.plain.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesFourWordClasses#plain(I)I" _root_.spec.NamesFourWordClasses.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.\x53orry#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.So_rry.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.\x53orry#f(II)I" _root_.spec.So_rry.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.\x55nsafeBox#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.Un_safeBox.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.\x55nsafeBox#f(I)I" _root_.spec.Un_safeBox.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.\x61xiom#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.ax_iom.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.\x61xiom#f(I)I" _root_.spec.ax_iom.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.\x69mplemented_by#f(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.im_plemented_by.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.\x69mplemented_by#f(II)I" _root_.spec.im_plemented_by.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.\x75nsafe#f(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.un_safe.f.tv : _root_.Sem.tv _root_.Ir.doc "spec.\x75nsafe#f(I)I" _root_.spec.un_safe.f [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
