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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCallee#callsNopCallee(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCallee#nopCallee(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.NopCallee#voidCallee(I)V"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCallee#callsNopCallee(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCallee#nopCallee(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.NopCallee#voidCallee(I)V"

achates_tv_activation_root _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I" "review.NopCallee#nopCallee(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I" "review.NopCallee#callsNopCallee(I)I" "review.NopCallee#nopCallee(I)I"

achates_tv_active_leaf "active:review.NopCallee#callsNopCallee(I)I:0" ["review.NopCallee#callsNopCallee(I)I", "review.NopCallee#nopCallee(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") "review.NopCallee#callsNopCallee(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") "review.NopCallee#nopCallee(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCallee#nopCallee(I)I") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I" (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I" (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I"

achates_tv_route_record _root_.Ir.doc "review.NopCallee#nopCallee(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") "review.NopCallee#callsNopCallee(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") "review.NopCallee#nopCallee(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#callsNopCallee(I)I:0") "review.NopCallee#callsNopCallee(I)I"

achates_tv_words _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCallee#nopCallee(I)I"

achates_tv_active_leaf "active:review.NopCallee#nopCallee(I)I:0" ["review.NopCallee#nopCallee(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0") "review.NopCallee#nopCallee(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCallee#nopCallee(I)I") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCallee#nopCallee(I)I" (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCallee#nopCallee(I)I" (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_reads _root_.Ir.doc "review.NopCallee#nopCallee(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.NopCallee#nopCallee(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0") "review.NopCallee#nopCallee(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#nopCallee(I)I:0") "review.NopCallee#nopCallee(I)I"

achates_tv_words _root_.Ir.doc "review.NopCallee#nopCallee(I)I"

achates_tv_activation_root _root_.Ir.doc "review.NopCallee#voidCallee(I)V"

achates_tv_active_leaf "active:review.NopCallee#voidCallee(I)V:0" ["review.NopCallee#voidCallee(I)V"]

achates_tv_order_key (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0") 0

achates_tv_order (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_reached_member (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0") "review.NopCallee#voidCallee(I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.NopCallee#voidCallee(I)V") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_activation_included _root_.Ir.doc "review.NopCallee#voidCallee(I)V" (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_activation_complete _root_.Ir.doc "review.NopCallee#voidCallee(I)V" (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_reads _root_.Ir.doc "review.NopCallee#voidCallee(I)V"

achates_tv_empty_reads _root_.Ir.doc "review.NopCallee#voidCallee(I)V"

achates_tv_route_record _root_.Ir.doc "review.NopCallee#voidCallee(I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0") "review.NopCallee#voidCallee(I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.NopCallee#voidCallee(I)V:0") "review.NopCallee#voidCallee(I)V"

achates_tv_words _root_.Ir.doc "review.NopCallee#voidCallee(I)V"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I" _root_.review.NopCallee.callsNopCallee

achates_tv_scalar_entry _root_.Ir.doc "review.NopCallee#nopCallee(I)I" _root_.review.NopCallee.nopCallee

achates_tv_scalar_entry _root_.Ir.doc "review.NopCallee#voidCallee(I)V" _root_.review.NopCallee.voidCallee

-- tv-method: "review.NopCallee#nopCallee(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCallee.nopCallee.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCallee#nopCallee(I)I" _root_.review.NopCallee.nopCallee [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCallee#callsNopCallee(I)I"
-- tv-kinds: call.static,expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.NopCallee.callsNopCallee.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCallee#callsNopCallee(I)I" _root_.review.NopCallee.callsNopCallee [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.NopCallee#voidCallee(I)V"
-- tv-kinds: stmt.return,type.I,type.V
-- tv-covered: yes
theorem review.NopCallee.voidCallee.tv : _root_.Sem.tv _root_.Ir.doc "review.NopCallee#voidCallee(I)V" _root_.review.NopCallee.voidCallee [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
