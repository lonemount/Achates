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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.CopyBound#at255(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.CopyBound#at256(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.CopyBound#at257(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.CopyBound#left129(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.CopyBound#at255(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.CopyBound#at256(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.CopyBound#at257(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.CopyBound#left129(I)I"

achates_tv_activation_root _root_.Ir.doc "p.CopyBound#at255(I)I"

achates_tv_active_leaf "active:p.CopyBound#at255(I)I:0" ["p.CopyBound#at255(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.CopyBound#at255(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.CopyBound#at255(I)I:0") "p.CopyBound#at255(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.CopyBound#at255(I)I") (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at255(I)I:0") (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.CopyBound#at255(I)I" (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.CopyBound#at255(I)I" (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_reads _root_.Ir.doc "p.CopyBound#at255(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.CopyBound#at255(I)I"

achates_tv_route_record _root_.Ir.doc "p.CopyBound#at255(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at255(I)I:0") "p.CopyBound#at255(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at255(I)I:0") (achates_tv_active% "active:p.CopyBound#at255(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at255(I)I:0") "p.CopyBound#at255(I)I"

achates_tv_words _root_.Ir.doc "p.CopyBound#at255(I)I"

achates_tv_activation_root _root_.Ir.doc "p.CopyBound#at256(I)I"

achates_tv_active_leaf "active:p.CopyBound#at256(I)I:0" ["p.CopyBound#at256(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.CopyBound#at256(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.CopyBound#at256(I)I:0") "p.CopyBound#at256(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.CopyBound#at256(I)I") (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at256(I)I:0") (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.CopyBound#at256(I)I" (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.CopyBound#at256(I)I" (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_reads _root_.Ir.doc "p.CopyBound#at256(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.CopyBound#at256(I)I"

achates_tv_route_record _root_.Ir.doc "p.CopyBound#at256(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at256(I)I:0") "p.CopyBound#at256(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at256(I)I:0") (achates_tv_active% "active:p.CopyBound#at256(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at256(I)I:0") "p.CopyBound#at256(I)I"

achates_tv_words _root_.Ir.doc "p.CopyBound#at256(I)I"

achates_tv_activation_root _root_.Ir.doc "p.CopyBound#at257(I)I"

achates_tv_active_leaf "active:p.CopyBound#at257(I)I:0" ["p.CopyBound#at257(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.CopyBound#at257(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.CopyBound#at257(I)I:0") "p.CopyBound#at257(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.CopyBound#at257(I)I") (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at257(I)I:0") (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.CopyBound#at257(I)I" (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.CopyBound#at257(I)I" (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_reads _root_.Ir.doc "p.CopyBound#at257(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.CopyBound#at257(I)I"

achates_tv_route_record _root_.Ir.doc "p.CopyBound#at257(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at257(I)I:0") "p.CopyBound#at257(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at257(I)I:0") (achates_tv_active% "active:p.CopyBound#at257(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#at257(I)I:0") "p.CopyBound#at257(I)I"

achates_tv_words _root_.Ir.doc "p.CopyBound#at257(I)I"

achates_tv_activation_root _root_.Ir.doc "p.CopyBound#left129(I)I"

achates_tv_active_leaf "active:p.CopyBound#left129(I)I:0" ["p.CopyBound#left129(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.CopyBound#left129(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.CopyBound#left129(I)I:0") "p.CopyBound#left129(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.CopyBound#left129(I)I") (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#left129(I)I:0") (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.CopyBound#left129(I)I" (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.CopyBound#left129(I)I" (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_reads _root_.Ir.doc "p.CopyBound#left129(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.CopyBound#left129(I)I"

achates_tv_route_record _root_.Ir.doc "p.CopyBound#left129(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#left129(I)I:0") "p.CopyBound#left129(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#left129(I)I:0") (achates_tv_active% "active:p.CopyBound#left129(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.CopyBound#left129(I)I:0") "p.CopyBound#left129(I)I"

achates_tv_words _root_.Ir.doc "p.CopyBound#left129(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.CopyBound#at255(I)I" _root_.p.CopyBound.at255

achates_tv_scalar_entry _root_.Ir.doc "p.CopyBound#at256(I)I" _root_.p.CopyBound.at256

achates_tv_scalar_entry _root_.Ir.doc "p.CopyBound#at257(I)I" _root_.p.CopyBound.at257

achates_tv_scalar_entry _root_.Ir.doc "p.CopyBound#left129(I)I" _root_.p.CopyBound.left129

-- tv-method: "p.CopyBound#at255(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.CopyBound.at255.tv : _root_.Sem.tv _root_.Ir.doc "p.CopyBound#at255(I)I" _root_.p.CopyBound.at255 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.CopyBound#at256(I)I"
-- tv-kinds: expr.binop,expr.load,expr.unop,op.iadd,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.CopyBound.at256.tv : _root_.Sem.tv _root_.Ir.doc "p.CopyBound#at256(I)I" _root_.p.CopyBound.at256 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.CopyBound#at257(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.CopyBound.at257.tv : _root_.Sem.tv _root_.Ir.doc "p.CopyBound#at257(I)I" _root_.p.CopyBound.at257 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.CopyBound#left129(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.CopyBound.left129.tv : _root_.Sem.tv _root_.Ir.doc "p.CopyBound#left129(I)I" _root_.p.CopyBound.left129 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
