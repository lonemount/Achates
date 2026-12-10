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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_active_leaf "active:pitfall.PitAddOverflowIntKt#add(II)I:0" ["pitfall.PitAddOverflowIntKt#add(II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0") "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0") "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#add(II)I:0") "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_active_leaf "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0" ["pitfall.PitAddOverflowIntKt#addMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0") "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0") "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMax(I)I:0") "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_active_leaf "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0" ["pitfall.PitAddOverflowIntKt#addMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0") "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0") "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addMin(I)I:0") "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_active_leaf "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0" ["pitfall.PitAddOverflowIntKt#addOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0") "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0") "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#addOne(I)I:0") "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_active_leaf "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0" ["pitfall.PitAddOverflowIntKt#sum3(III)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0") "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I" (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0") "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowIntKt#sum3(III)I:0") "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I" _root_.pitfall.PitAddOverflowIntKt.add

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I" _root_.pitfall.PitAddOverflowIntKt.addMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I" _root_.pitfall.PitAddOverflowIntKt.addMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I" _root_.pitfall.PitAddOverflowIntKt.addOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I" _root_.pitfall.PitAddOverflowIntKt.sum3

-- tv-method: "pitfall.PitAddOverflowIntKt#add(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAddOverflowIntKt.add.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowIntKt#add(II)I" _root_.pitfall.PitAddOverflowIntKt.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowIntKt#addMax(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAddOverflowIntKt.addMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMax(I)I" _root_.pitfall.PitAddOverflowIntKt.addMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowIntKt#addMin(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAddOverflowIntKt.addMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addMin(I)I" _root_.pitfall.PitAddOverflowIntKt.addMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowIntKt#addOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAddOverflowIntKt.addOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowIntKt#addOne(I)I" _root_.pitfall.PitAddOverflowIntKt.addOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowIntKt#sum3(III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitAddOverflowIntKt.sum3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowIntKt#sum3(III)I" _root_.pitfall.PitAddOverflowIntKt.sum3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
