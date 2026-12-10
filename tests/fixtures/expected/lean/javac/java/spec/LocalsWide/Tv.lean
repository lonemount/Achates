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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsWide#wideInt(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsWide#wideIntMid(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LocalsWide#wideLong(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsWide#wideInt(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsWide#wideIntMid(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LocalsWide#wideLong(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_active_leaf "active:spec.LocalsWide#wideIincDelta(I)I:0" ["spec.LocalsWide#wideIincDelta(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0") "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I" (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I" (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0") "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincDelta(I)I:0") "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_active_leaf "active:spec.LocalsWide#wideIincSlot(I)I:0" ["spec.LocalsWide#wideIincSlot(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0") "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I" (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I" (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0") "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIincSlot(I)I:0") "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsWide#wideInt(I)I"

achates_tv_active_leaf "active:spec.LocalsWide#wideInt(I)I:0" ["spec.LocalsWide#wideInt(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0") "spec.LocalsWide#wideInt(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsWide#wideInt(I)I") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsWide#wideInt(I)I" (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsWide#wideInt(I)I" (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsWide#wideInt(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsWide#wideInt(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsWide#wideInt(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0") "spec.LocalsWide#wideInt(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideInt(I)I:0") "spec.LocalsWide#wideInt(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsWide#wideInt(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I"

achates_tv_active_leaf "active:spec.LocalsWide#wideIntMid(I)I:0" ["spec.LocalsWide#wideIntMid(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0") "spec.LocalsWide#wideIntMid(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I" (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I" (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I"

achates_tv_route_record _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0") "spec.LocalsWide#wideIntMid(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideIntMid(I)I:0") "spec.LocalsWide#wideIntMid(I)I"

achates_tv_words _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.LocalsWide#wideLong(J)J"

achates_tv_active_leaf "active:spec.LocalsWide#wideLong(J)J:0" ["spec.LocalsWide#wideLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0") "spec.LocalsWide#wideLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LocalsWide#wideLong(J)J") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LocalsWide#wideLong(J)J" (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LocalsWide#wideLong(J)J" (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LocalsWide#wideLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LocalsWide#wideLong(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LocalsWide#wideLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0") "spec.LocalsWide#wideLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LocalsWide#wideLong(J)J:0") "spec.LocalsWide#wideLong(J)J"

achates_tv_words _root_.Ir.doc "spec.LocalsWide#wideLong(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I" _root_.spec.LocalsWide.wideIincDelta

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I" _root_.spec.LocalsWide.wideIincSlot

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsWide#wideInt(I)I" _root_.spec.LocalsWide.wideInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I" _root_.spec.LocalsWide.wideIntMid

achates_tv_scalar_entry _root_.Ir.doc "spec.LocalsWide#wideLong(J)J" _root_.spec.LocalsWide.wideLong

-- tv-method: "spec.LocalsWide#wideIincDelta(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsWide.wideIincDelta.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsWide#wideIincDelta(I)I" _root_.spec.LocalsWide.wideIincDelta [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsWide#wideIincSlot(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsWide.wideIincSlot.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsWide#wideIincSlot(I)I" _root_.spec.LocalsWide.wideIincSlot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsWide#wideInt(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.ixor,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsWide.wideInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsWide#wideInt(I)I" _root_.spec.LocalsWide.wideInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsWide#wideIntMid(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.LocalsWide.wideIntMid.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsWide#wideIntMid(I)I" _root_.spec.LocalsWide.wideIntMid [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LocalsWide#wideLong(J)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.iadd,op.l2i,op.ladd,op.lmul,op.lxor,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LocalsWide.wideLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.LocalsWide#wideLong(J)J" _root_.spec.LocalsWide.wideLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
