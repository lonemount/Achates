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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Shared#local(Z)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Shared#names(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Shared#twice(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Shared#local(Z)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Shared#names(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Shared#twice(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Shared#local(Z)Z"

achates_tv_active_leaf "active:p.Shared#local(Z)Z:0" ["p.Shared#local(Z)Z"]

achates_tv_order_key (achates_tv_active% "active:p.Shared#local(Z)Z:0") 0

achates_tv_order (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_reached_member (achates_tv_active% "active:p.Shared#local(Z)Z:0") "p.Shared#local(Z)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Shared#local(Z)Z") (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#local(Z)Z:0") (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_activation_included _root_.Ir.doc "p.Shared#local(Z)Z" (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_activation_complete _root_.Ir.doc "p.Shared#local(Z)Z" (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_reads _root_.Ir.doc "p.Shared#local(Z)Z"

achates_tv_empty_reads _root_.Ir.doc "p.Shared#local(Z)Z"

achates_tv_route_record _root_.Ir.doc "p.Shared#local(Z)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#local(Z)Z:0") "p.Shared#local(Z)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#local(Z)Z:0") (achates_tv_active% "active:p.Shared#local(Z)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#local(Z)Z:0") "p.Shared#local(Z)Z"

achates_tv_words _root_.Ir.doc "p.Shared#local(Z)Z"

achates_tv_activation_root _root_.Ir.doc "p.Shared#names(IJ)J"

achates_tv_active_leaf "active:p.Shared#names(IJ)J:0" ["p.Shared#names(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:p.Shared#names(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:p.Shared#names(IJ)J:0") "p.Shared#names(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Shared#names(IJ)J") (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#names(IJ)J:0") (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "p.Shared#names(IJ)J" (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "p.Shared#names(IJ)J" (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_reads _root_.Ir.doc "p.Shared#names(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "p.Shared#names(IJ)J"

achates_tv_route_record _root_.Ir.doc "p.Shared#names(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#names(IJ)J:0") "p.Shared#names(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#names(IJ)J:0") (achates_tv_active% "active:p.Shared#names(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#names(IJ)J:0") "p.Shared#names(IJ)J"

achates_tv_words _root_.Ir.doc "p.Shared#names(IJ)J"

achates_tv_activation_root _root_.Ir.doc "p.Shared#twice(I)I"

achates_tv_active_leaf "active:p.Shared#twice(I)I:0" ["p.Shared#twice(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Shared#twice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Shared#twice(I)I:0") "p.Shared#twice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Shared#twice(I)I") (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#twice(I)I:0") (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Shared#twice(I)I" (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Shared#twice(I)I" (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Shared#twice(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Shared#twice(I)I"

achates_tv_route_record _root_.Ir.doc "p.Shared#twice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#twice(I)I:0") "p.Shared#twice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#twice(I)I:0") (achates_tv_active% "active:p.Shared#twice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Shared#twice(I)I:0") "p.Shared#twice(I)I"

achates_tv_words _root_.Ir.doc "p.Shared#twice(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.Shared#local(Z)Z" _root_.p.Shared.«local»

achates_tv_scalar_entry _root_.Ir.doc "p.Shared#names(IJ)J" _root_.p.Shared.names

achates_tv_scalar_entry _root_.Ir.doc "p.Shared#twice(I)I" _root_.p.Shared.twice

-- tv-method: "p.Shared#local(Z)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem p.Shared.«local».tv : _root_.Sem.tv _root_.Ir.doc "p.Shared#local(Z)Z" _root_.p.Shared.«local» [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Shared#names(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem p.Shared.names.tv : _root_.Sem.tv _root_.Ir.doc "p.Shared#names(IJ)J" _root_.p.Shared.names [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Shared#twice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Shared.twice.tv : _root_.Sem.tv _root_.Ir.doc "p.Shared#twice(I)I" _root_.p.Shared.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
