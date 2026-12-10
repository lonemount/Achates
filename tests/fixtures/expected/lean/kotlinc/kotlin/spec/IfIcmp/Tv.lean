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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#clamp(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#cmp3(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#constLeft(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#constRight(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#diffLess(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#eq(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#ge(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#gt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#le(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#lt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmpKt#ne(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#clamp(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#cmp3(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#constLeft(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#constRight(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#diffLess(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#eq(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#ge(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#gt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#le(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#lt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmpKt#ne(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#clamp(III)I:0" ["spec.IfIcmpKt#clamp(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0") "spec.IfIcmpKt#clamp(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I" (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I" (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0") "spec.IfIcmpKt#clamp(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#clamp(III)I:0") "spec.IfIcmpKt#clamp(III)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#cmp3(II)I:0" ["spec.IfIcmpKt#cmp3(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0") "spec.IfIcmpKt#cmp3(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I" (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I" (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0") "spec.IfIcmpKt#cmp3(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#cmp3(II)I:0") "spec.IfIcmpKt#cmp3(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#constLeft(I)I:0" ["spec.IfIcmpKt#constLeft(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0") "spec.IfIcmpKt#constLeft(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I" (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I" (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0") "spec.IfIcmpKt#constLeft(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constLeft(I)I:0") "spec.IfIcmpKt#constLeft(I)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#constRight(I)I:0" ["spec.IfIcmpKt#constRight(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0") "spec.IfIcmpKt#constRight(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I" (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I" (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0") "spec.IfIcmpKt#constRight(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#constRight(I)I:0") "spec.IfIcmpKt#constRight(I)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#diffLess(II)I:0" ["spec.IfIcmpKt#diffLess(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0") "spec.IfIcmpKt#diffLess(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I" (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I" (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0") "spec.IfIcmpKt#diffLess(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#diffLess(II)I:0") "spec.IfIcmpKt#diffLess(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#eq(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#eq(II)I:0" ["spec.IfIcmpKt#eq(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0") "spec.IfIcmpKt#eq(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#eq(II)I") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#eq(II)I" (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#eq(II)I" (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#eq(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#eq(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#eq(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0") "spec.IfIcmpKt#eq(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#eq(II)I:0") "spec.IfIcmpKt#eq(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#eq(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#exprBoth(III)I:0" ["spec.IfIcmpKt#exprBoth(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0") "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I" (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I" (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0") "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#exprBoth(III)I:0") "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#ge(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#ge(II)I:0" ["spec.IfIcmpKt#ge(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0") "spec.IfIcmpKt#ge(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#ge(II)I") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#ge(II)I" (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#ge(II)I" (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#ge(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#ge(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#ge(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0") "spec.IfIcmpKt#ge(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ge(II)I:0") "spec.IfIcmpKt#ge(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#ge(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#gt(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#gt(II)I:0" ["spec.IfIcmpKt#gt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0") "spec.IfIcmpKt#gt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#gt(II)I") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#gt(II)I" (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#gt(II)I" (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#gt(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#gt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#gt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0") "spec.IfIcmpKt#gt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#gt(II)I:0") "spec.IfIcmpKt#gt(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#gt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#le(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#le(II)I:0" ["spec.IfIcmpKt#le(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0") "spec.IfIcmpKt#le(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#le(II)I") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#le(II)I" (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#le(II)I" (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#le(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#le(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#le(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0") "spec.IfIcmpKt#le(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#le(II)I:0") "spec.IfIcmpKt#le(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#le(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#lt(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#lt(II)I:0" ["spec.IfIcmpKt#lt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0") "spec.IfIcmpKt#lt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#lt(II)I") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#lt(II)I" (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#lt(II)I" (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#lt(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#lt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#lt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0") "spec.IfIcmpKt#lt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#lt(II)I:0") "spec.IfIcmpKt#lt(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#lt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#max(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#max(II)I:0" ["spec.IfIcmpKt#max(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0") "spec.IfIcmpKt#max(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#max(II)I") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#max(II)I" (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#max(II)I" (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#max(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#max(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#max(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0") "spec.IfIcmpKt#max(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#max(II)I:0") "spec.IfIcmpKt#max(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#max(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmpKt#ne(II)I"

achates_tv_active_leaf "active:spec.IfIcmpKt#ne(II)I:0" ["spec.IfIcmpKt#ne(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0") "spec.IfIcmpKt#ne(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmpKt#ne(II)I") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmpKt#ne(II)I" (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmpKt#ne(II)I" (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmpKt#ne(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmpKt#ne(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmpKt#ne(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0") "spec.IfIcmpKt#ne(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmpKt#ne(II)I:0") "spec.IfIcmpKt#ne(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmpKt#ne(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I" _root_.spec.IfIcmpKt.clamp

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I" _root_.spec.IfIcmpKt.cmp3

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I" _root_.spec.IfIcmpKt.constLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I" _root_.spec.IfIcmpKt.constRight

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I" _root_.spec.IfIcmpKt.diffLess

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#eq(II)I" _root_.spec.IfIcmpKt.eq

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I" _root_.spec.IfIcmpKt.exprBoth

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#ge(II)I" _root_.spec.IfIcmpKt.ge

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#gt(II)I" _root_.spec.IfIcmpKt.gt

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#le(II)I" _root_.spec.IfIcmpKt.le

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#lt(II)I" _root_.spec.IfIcmpKt.lt

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#max(II)I" _root_.spec.IfIcmpKt.max

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmpKt#ne(II)I" _root_.spec.IfIcmpKt.ne

-- tv-method: "spec.IfIcmpKt#clamp(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.clamp.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#clamp(III)I" _root_.spec.IfIcmpKt.clamp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#cmp3(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.cmp3.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#cmp3(II)I" _root_.spec.IfIcmpKt.cmp3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#constLeft(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.constLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#constLeft(I)I" _root_.spec.IfIcmpKt.constLeft [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#constRight(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.constRight.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#constRight(I)I" _root_.spec.IfIcmpKt.constRight [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#diffLess(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.isub,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.diffLess.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#diffLess(II)I" _root_.spec.IfIcmpKt.diffLess [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#eq(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.eq.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#eq(II)I" _root_.spec.IfIcmpKt.eq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#exprBoth(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmpne,op.imul,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.exprBoth.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#exprBoth(III)I" _root_.spec.IfIcmpKt.exprBoth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#ge(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.ge.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#ge(II)I" _root_.spec.IfIcmpKt.ge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#gt(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.gt.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#gt(II)I" _root_.spec.IfIcmpKt.gt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#le(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.le.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#le(II)I" _root_.spec.IfIcmpKt.le [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#lt(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.lt.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#lt(II)I" _root_.spec.IfIcmpKt.lt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#max(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.max.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#max(II)I" _root_.spec.IfIcmpKt.max [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmpKt#ne(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmpKt.ne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmpKt#ne(II)I" _root_.spec.IfIcmpKt.ne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
