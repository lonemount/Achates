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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 6

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 7

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 8

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 13

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 14

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 15

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 16

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 17

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 18

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 19

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 20

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 21

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 14 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 18 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 20 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 16 16

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 32

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.AbsentRef#plain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Helper#inc(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.AbsentRef#plain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Helper#inc(I)I"

achates_tv_activation_root _root_.Ir.doc "review.AbsentRef#plain(I)I"

achates_tv_activation_edge _root_.Ir.doc "review.AbsentRef#plain(I)I" "review.Helper#inc(I)I"

achates_tv_activation_reach _root_.Ir.doc "review.AbsentRef#plain(I)I" "review.AbsentRef#plain(I)I" "review.Helper#inc(I)I"

achates_tv_active_leaf "active:review.AbsentRef#plain(I)I:0" ["review.AbsentRef#plain(I)I", "review.Helper#inc(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") 0

achates_tv_order_key (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") 0 2

achates_tv_order (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") "review.AbsentRef#plain(I)I"

achates_tv_reached_member (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") "review.Helper#inc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.AbsentRef#plain(I)I") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Helper#inc(I)I") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.AbsentRef#plain(I)I" (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.AbsentRef#plain(I)I" (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_reads _root_.Ir.doc "review.AbsentRef#plain(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.AbsentRef#plain(I)I"

achates_tv_route_record _root_.Ir.doc "review.AbsentRef#plain(I)I"

achates_tv_route_record _root_.Ir.doc "review.Helper#inc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") "review.AbsentRef#plain(I)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") "review.Helper#inc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.AbsentRef#plain(I)I:0") "review.AbsentRef#plain(I)I"

achates_tv_words _root_.Ir.doc "review.AbsentRef#plain(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Helper#inc(I)I"

achates_tv_active_leaf "active:review.Helper#inc(I)I:0" ["review.Helper#inc(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Helper#inc(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Helper#inc(I)I:0") "review.Helper#inc(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Helper#inc(I)I") (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Helper#inc(I)I:0") (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Helper#inc(I)I" (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Helper#inc(I)I" (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Helper#inc(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Helper#inc(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Helper#inc(I)I:0") "review.Helper#inc(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Helper#inc(I)I:0") (achates_tv_active% "active:review.Helper#inc(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Helper#inc(I)I:0") "review.Helper#inc(I)I"

achates_tv_words _root_.Ir.doc "review.Helper#inc(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.AbsentRef#plain(I)I" _root_.review.AbsentRef.plain

achates_tv_scalar_entry _root_.Ir.doc "review.Helper#inc(I)I" _root_.review.Helper.inc

-- tv-method: "review.Helper#inc(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.return,type.I
-- tv-covered: yes
theorem review.Helper.inc.tv : _root_.Sem.tv _root_.Ir.doc "review.Helper#inc(I)I" _root_.review.Helper.inc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.AbsentRef#plain(I)I"
-- tv-kinds: call.static,expr.load,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem review.AbsentRef.plain.tv : _root_.Sem.tv _root_.Ir.doc "review.AbsentRef#plain(I)I" _root_.review.AbsentRef.plain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
