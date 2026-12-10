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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchSparse#sparse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchSparse#sparse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I"

achates_tv_active_leaf "active:tricky.SwitchSparse#sparse(I)I:0" ["tricky.SwitchSparse#sparse(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0") "tricky.SwitchSparse#sparse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0") "tricky.SwitchSparse#sparse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparse(I)I:0") "tricky.SwitchSparse#sparse(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_active_leaf "active:tricky.SwitchSparse#sparseExtremes(I)I:0" ["tricky.SwitchSparse#sparseExtremes(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0") "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0") "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseExtremes(I)I:0") "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_active_leaf "active:tricky.SwitchSparse#sparseShifted(I)I:0" ["tricky.SwitchSparse#sparseShifted(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0") "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0") "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseShifted(I)I:0") "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_active_leaf "active:tricky.SwitchSparse#sparseSingle(I)I:0" ["tricky.SwitchSparse#sparseSingle(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0") "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I" (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0") "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSingle(I)I:0") "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_active_leaf "active:tricky.SwitchSparse#sparseSum(I)J:0" ["tricky.SwitchSparse#sparseSum(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0") "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J" (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J" (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0") "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchSparse#sparseSum(I)J:0") "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_words _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I" _root_.tricky.SwitchSparse.sparse

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I" _root_.tricky.SwitchSparse.sparseExtremes

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I" _root_.tricky.SwitchSparse.sparseShifted

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I" _root_.tricky.SwitchSparse.sparseSingle

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J" _root_.tricky.SwitchSparse.sparseSum

-- tv-method: "tricky.SwitchSparse#sparse(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchSparse.sparse.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchSparse#sparse(I)I" _root_.tricky.SwitchSparse.sparse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchSparse#sparseExtremes(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchSparse.sparseExtremes.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchSparse#sparseExtremes(I)I" _root_.tricky.SwitchSparse.sparseExtremes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchSparse#sparseShifted(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchSparse.sparseShifted.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchSparse#sparseShifted(I)I" _root_.tricky.SwitchSparse.sparseShifted [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchSparse#sparseSingle(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchSparse.sparseSingle.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchSparse#sparseSingle(I)I" _root_.tricky.SwitchSparse.sparseSingle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchSparse#sparseSum(I)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ishl,op.ladd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.SwitchSparse.sparseSum.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchSparse#sparseSum(I)J" _root_.tricky.SwitchSparse.sparseSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
