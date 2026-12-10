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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnicode#größe(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnicode#params(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnicode#π(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.NamesUnicode#変換(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnicode#größe(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnicode#params(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnicode#π(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.NamesUnicode#変換(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnicode#größe(I)I"

achates_tv_active_leaf "active:spec.NamesUnicode#größe(I)I:0" ["spec.NamesUnicode#größe(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0") "spec.NamesUnicode#größe(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnicode#größe(I)I") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnicode#größe(I)I" (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnicode#größe(I)I" (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnicode#größe(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnicode#größe(I)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnicode#größe(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0") "spec.NamesUnicode#größe(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#größe(I)I:0") "spec.NamesUnicode#größe(I)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnicode#größe(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnicode#params(II)I"

achates_tv_active_leaf "active:spec.NamesUnicode#params(II)I:0" ["spec.NamesUnicode#params(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0") "spec.NamesUnicode#params(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnicode#params(II)I") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnicode#params(II)I" (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnicode#params(II)I" (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnicode#params(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnicode#params(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnicode#params(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0") "spec.NamesUnicode#params(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#params(II)I:0") "spec.NamesUnicode#params(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnicode#params(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnicode#π(J)J"

achates_tv_active_leaf "active:spec.NamesUnicode#π(J)J:0" ["spec.NamesUnicode#π(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0") "spec.NamesUnicode#π(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnicode#π(J)J") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnicode#π(J)J" (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnicode#π(J)J" (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnicode#π(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnicode#π(J)J"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnicode#π(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0") "spec.NamesUnicode#π(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#π(J)J:0") "spec.NamesUnicode#π(J)J"

achates_tv_words _root_.Ir.doc "spec.NamesUnicode#π(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.NamesUnicode#変換(II)I"

achates_tv_active_leaf "active:spec.NamesUnicode#変換(II)I:0" ["spec.NamesUnicode#変換(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0") "spec.NamesUnicode#変換(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.NamesUnicode#変換(II)I") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.NamesUnicode#変換(II)I" (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.NamesUnicode#変換(II)I" (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.NamesUnicode#変換(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.NamesUnicode#変換(II)I"

achates_tv_route_record _root_.Ir.doc "spec.NamesUnicode#変換(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0") "spec.NamesUnicode#変換(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.NamesUnicode#変換(II)I:0") "spec.NamesUnicode#変換(II)I"

achates_tv_words _root_.Ir.doc "spec.NamesUnicode#変換(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnicode#größe(I)I" _root_.spec.NamesUnicode.«größe»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnicode#params(II)I" _root_.spec.NamesUnicode.params

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnicode#π(J)J" _root_.spec.NamesUnicode.«π»

achates_tv_scalar_entry _root_.Ir.doc "spec.NamesUnicode#変換(II)I" _root_.spec.NamesUnicode.«変換»

-- tv-method: "spec.NamesUnicode#größe(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnicode.«größe».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnicode#größe(I)I" _root_.spec.NamesUnicode.«größe» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnicode#params(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,op.isub,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnicode.params.tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnicode#params(II)I" _root_.spec.NamesUnicode.params [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnicode#π(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lmul,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.NamesUnicode.«π».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnicode#π(J)J" _root_.spec.NamesUnicode.«π» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.NamesUnicode#変換(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.NamesUnicode.«変換».tv : _root_.Sem.tv _root_.Ir.doc "spec.NamesUnicode#変換(II)I" _root_.spec.NamesUnicode.«変換» [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
