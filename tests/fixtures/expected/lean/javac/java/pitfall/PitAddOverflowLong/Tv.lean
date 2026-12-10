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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLong#add(JJ)J:0" ["pitfall.PitAddOverflowLong#add(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0") "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0") "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#add(JJ)J:0") "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLong#addMax(J)J:0" ["pitfall.PitAddOverflowLong#addMax(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0") "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0") "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMax(J)J:0") "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLong#addMin(J)J:0" ["pitfall.PitAddOverflowLong#addMin(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0") "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0") "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addMin(J)J:0") "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLong#addOne(J)J:0" ["pitfall.PitAddOverflowLong#addOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0") "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0") "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#addOne(J)J:0") "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_active_leaf "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0" ["pitfall.PitAddOverflowLong#sum3(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0") "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J" (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0") "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitAddOverflowLong#sum3(JJJ)J:0") "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J" _root_.pitfall.PitAddOverflowLong.add

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J" _root_.pitfall.PitAddOverflowLong.addMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J" _root_.pitfall.PitAddOverflowLong.addMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J" _root_.pitfall.PitAddOverflowLong.addOne

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J" _root_.pitfall.PitAddOverflowLong.sum3

-- tv-method: "pitfall.PitAddOverflowLong#add(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLong.add.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLong#add(JJ)J" _root_.pitfall.PitAddOverflowLong.add [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLong#addMax(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLong.addMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLong#addMax(J)J" _root_.pitfall.PitAddOverflowLong.addMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLong#addMin(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLong.addMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLong#addMin(J)J" _root_.pitfall.PitAddOverflowLong.addMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLong#addOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLong.addOne.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLong#addOne(J)J" _root_.pitfall.PitAddOverflowLong.addOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitAddOverflowLong#sum3(JJJ)J"
-- tv-kinds: expr.binop,expr.load,op.ladd,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitAddOverflowLong.sum3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitAddOverflowLong#sum3(JJJ)J" _root_.pitfall.PitAddOverflowLong.sum3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
