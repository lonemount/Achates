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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0" ["pitfall.PitAddOverflowLongKt#add(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0") "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0") "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#add(JJ)J:0") "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0" ["pitfall.PitAddOverflowLongKt#addMax(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0") "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0") "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMax(J)J:0") "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0" ["pitfall.PitAddOverflowLongKt#addMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0") "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0") "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addMin(J)J:0") "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0" ["pitfall.PitAddOverflowLongKt#addOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0") "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0") "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#addOne(J)J:0") "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0" ["pitfall.PitAddOverflowLongKt#sum3(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0") "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0") "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLongKt#sum3(JJJ)J:0") "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J" _root_.pitfall.PitAddOverflowLongKt.add

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J" _root_.pitfall.PitAddOverflowLongKt.addMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J" _root_.pitfall.PitAddOverflowLongKt.addMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J" _root_.pitfall.PitAddOverflowLongKt.addOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J" _root_.pitfall.PitAddOverflowLongKt.sum3

-- tv-method: "pitfall.PitAddOverflowLongKt#add(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLongKt.add.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLongKt#add(JJ)J" _root_.pitfall.PitAddOverflowLongKt.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLongKt#addMax(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLongKt.addMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMax(J)J" _root_.pitfall.PitAddOverflowLongKt.addMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLongKt#addMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLongKt.addMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addMin(J)J" _root_.pitfall.PitAddOverflowLongKt.addMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLongKt#addOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLongKt.addOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLongKt#addOne(J)J" _root_.pitfall.PitAddOverflowLongKt.addOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLongKt#sum3(JJJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLongKt.sum3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLongKt#sum3(JJJ)J" _root_.pitfall.PitAddOverflowLongKt.sum3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
