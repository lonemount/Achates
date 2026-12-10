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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#bz(ZI)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#clash(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Names#sup(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#bz(ZI)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#clash(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Names#sup(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#bz(ZI)Z"

achates_tv_active_leaf "active:review.Names#bz(ZI)Z:0" ["review.Names#bz(ZI)Z"]

achates_tv_order_key (achates_tv_active% "active:review.Names#bz(ZI)Z:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#bz(ZI)Z:0") "review.Names#bz(ZI)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#bz(ZI)Z") (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#bz(ZI)Z:0") (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#bz(ZI)Z" (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#bz(ZI)Z" (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_reads _root_.Ir.doc "review.Names#bz(ZI)Z"

achates_tv_empty_reads _root_.Ir.doc "review.Names#bz(ZI)Z"

achates_tv_route_record _root_.Ir.doc "review.Names#bz(ZI)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#bz(ZI)Z:0") "review.Names#bz(ZI)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#bz(ZI)Z:0") (achates_tv_active% "active:review.Names#bz(ZI)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#bz(ZI)Z:0") "review.Names#bz(ZI)Z"

achates_tv_words _root_.Ir.doc "review.Names#bz(ZI)Z"

achates_tv_activation_root _root_.Ir.doc "review.Names#clash(II)I"

achates_tv_active_leaf "active:review.Names#clash(II)I:0" ["review.Names#clash(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#clash(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#clash(II)I:0") "review.Names#clash(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#clash(II)I") (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#clash(II)I:0") (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#clash(II)I" (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#clash(II)I" (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#clash(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#clash(II)I"

achates_tv_route_record _root_.Ir.doc "review.Names#clash(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#clash(II)I:0") "review.Names#clash(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#clash(II)I:0") (achates_tv_active% "active:review.Names#clash(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#clash(II)I:0") "review.Names#clash(II)I"

achates_tv_words _root_.Ir.doc "review.Names#clash(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Names#sup(I)I"

achates_tv_active_leaf "active:review.Names#sup(I)I:0" ["review.Names#sup(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Names#sup(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Names#sup(I)I:0") "review.Names#sup(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Names#sup(I)I") (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#sup(I)I:0") (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Names#sup(I)I" (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Names#sup(I)I" (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Names#sup(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Names#sup(I)I"

achates_tv_route_record _root_.Ir.doc "review.Names#sup(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#sup(I)I:0") "review.Names#sup(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#sup(I)I:0") (achates_tv_active% "active:review.Names#sup(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Names#sup(I)I:0") "review.Names#sup(I)I"

achates_tv_words _root_.Ir.doc "review.Names#sup(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Names#bz(ZI)Z" _root_.review.Names.bz

achates_tv_scalar_entry _root_.Ir.doc "review.Names#clash(II)I" _root_.review.Names.clash

achates_tv_scalar_entry _root_.Ir.doc "review.Names#sup(I)I" _root_.review.Names.sup

-- tv-method: "review.Names#bz(ZI)Z"
-- tv-kinds: expr.conv,expr.load,op.ofBool,op.toBool,place.local,stmt.assign,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem review.Names.bz.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#bz(ZI)Z" _root_.review.Names.bz [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Names#clash(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Names.clash.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#clash(II)I" _root_.review.Names.clash [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Names#sup(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.Names.sup.tv : _root_.Sem.tv _root_.Ir.doc "review.Names#sup(I)I" _root_.review.Names.sup [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
