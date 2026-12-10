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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#clamp(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#cmp3(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#constLeft(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#constRight(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#diffLess(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#eq(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#exprBoth(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#ge(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#gt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#le(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#lt(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#max(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IfIcmp#ne(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#clamp(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#cmp3(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#constLeft(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#constRight(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#diffLess(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#eq(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#exprBoth(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#ge(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#gt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#le(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#lt(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#max(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IfIcmp#ne(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#clamp(III)I"

achates_tv_active_leaf "active:spec.IfIcmp#clamp(III)I:0" ["spec.IfIcmp#clamp(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0") "spec.IfIcmp#clamp(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#clamp(III)I") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#clamp(III)I" (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#clamp(III)I" (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#clamp(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#clamp(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#clamp(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0") "spec.IfIcmp#clamp(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#clamp(III)I:0") "spec.IfIcmp#clamp(III)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#clamp(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#cmp3(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#cmp3(II)I:0" ["spec.IfIcmp#cmp3(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0") "spec.IfIcmp#cmp3(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#cmp3(II)I") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#cmp3(II)I" (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#cmp3(II)I" (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#cmp3(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#cmp3(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#cmp3(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0") "spec.IfIcmp#cmp3(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#cmp3(II)I:0") "spec.IfIcmp#cmp3(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#cmp3(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#constLeft(I)I"

achates_tv_active_leaf "active:spec.IfIcmp#constLeft(I)I:0" ["spec.IfIcmp#constLeft(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0") "spec.IfIcmp#constLeft(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#constLeft(I)I") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#constLeft(I)I" (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#constLeft(I)I" (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#constLeft(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#constLeft(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#constLeft(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0") "spec.IfIcmp#constLeft(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constLeft(I)I:0") "spec.IfIcmp#constLeft(I)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#constLeft(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#constRight(I)I"

achates_tv_active_leaf "active:spec.IfIcmp#constRight(I)I:0" ["spec.IfIcmp#constRight(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0") "spec.IfIcmp#constRight(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#constRight(I)I") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#constRight(I)I" (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#constRight(I)I" (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#constRight(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#constRight(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#constRight(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0") "spec.IfIcmp#constRight(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#constRight(I)I:0") "spec.IfIcmp#constRight(I)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#constRight(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#diffLess(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#diffLess(II)I:0" ["spec.IfIcmp#diffLess(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0") "spec.IfIcmp#diffLess(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#diffLess(II)I") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#diffLess(II)I" (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#diffLess(II)I" (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#diffLess(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#diffLess(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#diffLess(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0") "spec.IfIcmp#diffLess(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#diffLess(II)I:0") "spec.IfIcmp#diffLess(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#diffLess(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#eq(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#eq(II)I:0" ["spec.IfIcmp#eq(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0") "spec.IfIcmp#eq(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#eq(II)I") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#eq(II)I" (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#eq(II)I" (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#eq(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#eq(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#eq(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0") "spec.IfIcmp#eq(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#eq(II)I:0") "spec.IfIcmp#eq(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#eq(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I"

achates_tv_active_leaf "active:spec.IfIcmp#exprBoth(III)I:0" ["spec.IfIcmp#exprBoth(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0") "spec.IfIcmp#exprBoth(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I" (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I" (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0") "spec.IfIcmp#exprBoth(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#exprBoth(III)I:0") "spec.IfIcmp#exprBoth(III)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#ge(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#ge(II)I:0" ["spec.IfIcmp#ge(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0") "spec.IfIcmp#ge(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#ge(II)I") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#ge(II)I" (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#ge(II)I" (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#ge(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#ge(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#ge(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0") "spec.IfIcmp#ge(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ge(II)I:0") "spec.IfIcmp#ge(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#ge(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#gt(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#gt(II)I:0" ["spec.IfIcmp#gt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0") "spec.IfIcmp#gt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#gt(II)I") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#gt(II)I" (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#gt(II)I" (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#gt(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#gt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#gt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0") "spec.IfIcmp#gt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#gt(II)I:0") "spec.IfIcmp#gt(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#gt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#le(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#le(II)I:0" ["spec.IfIcmp#le(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#le(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#le(II)I:0") "spec.IfIcmp#le(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#le(II)I") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#le(II)I" (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#le(II)I" (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#le(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#le(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#le(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0") "spec.IfIcmp#le(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#le(II)I:0") "spec.IfIcmp#le(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#le(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#lt(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#lt(II)I:0" ["spec.IfIcmp#lt(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0") "spec.IfIcmp#lt(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#lt(II)I") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#lt(II)I" (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#lt(II)I" (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#lt(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#lt(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#lt(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0") "spec.IfIcmp#lt(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#lt(II)I:0") "spec.IfIcmp#lt(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#lt(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#max(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#max(II)I:0" ["spec.IfIcmp#max(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#max(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#max(II)I:0") "spec.IfIcmp#max(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#max(II)I") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#max(II)I" (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#max(II)I" (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#max(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#max(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#max(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0") "spec.IfIcmp#max(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#max(II)I:0") "spec.IfIcmp#max(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#max(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IfIcmp#ne(II)I"

achates_tv_active_leaf "active:spec.IfIcmp#ne(II)I:0" ["spec.IfIcmp#ne(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0") "spec.IfIcmp#ne(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IfIcmp#ne(II)I") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IfIcmp#ne(II)I" (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IfIcmp#ne(II)I" (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IfIcmp#ne(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IfIcmp#ne(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IfIcmp#ne(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0") "spec.IfIcmp#ne(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IfIcmp#ne(II)I:0") "spec.IfIcmp#ne(II)I"

achates_tv_words _root_.Ir.doc "spec.IfIcmp#ne(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#clamp(III)I" _root_.spec.IfIcmp.clamp

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#cmp3(II)I" _root_.spec.IfIcmp.cmp3

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#constLeft(I)I" _root_.spec.IfIcmp.constLeft

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#constRight(I)I" _root_.spec.IfIcmp.constRight

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#diffLess(II)I" _root_.spec.IfIcmp.diffLess

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#eq(II)I" _root_.spec.IfIcmp.eq

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I" _root_.spec.IfIcmp.exprBoth

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#ge(II)I" _root_.spec.IfIcmp.ge

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#gt(II)I" _root_.spec.IfIcmp.gt

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#le(II)I" _root_.spec.IfIcmp.le

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#lt(II)I" _root_.spec.IfIcmp.lt

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#max(II)I" _root_.spec.IfIcmp.max

achates_tv_scalar_entry _root_.Ir.doc "spec.IfIcmp#ne(II)I" _root_.spec.IfIcmp.ne

-- tv-method: "spec.IfIcmp#clamp(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.clamp.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#clamp(III)I" _root_.spec.IfIcmp.clamp [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#cmp3(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.cmp3.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#cmp3(II)I" _root_.spec.IfIcmp.cmp3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#constLeft(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.constLeft.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#constLeft(I)I" _root_.spec.IfIcmp.constLeft [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#constRight(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.constRight.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#constRight(I)I" _root_.spec.IfIcmp.constRight [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#diffLess(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.isub,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.diffLess.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#diffLess(II)I" _root_.spec.IfIcmp.diffLess [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#eq(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.eq.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#eq(II)I" _root_.spec.IfIcmp.eq [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#exprBoth(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmpne,op.imul,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.exprBoth.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#exprBoth(III)I" _root_.spec.IfIcmp.exprBoth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#ge(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmplt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.ge.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#ge(II)I" _root_.spec.IfIcmp.ge [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#gt(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.gt.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#gt(II)I" _root_.spec.IfIcmp.gt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#le(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpgt,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.le.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#le(II)I" _root_.spec.IfIcmp.le [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#lt(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.lt.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#lt(II)I" _root_.spec.IfIcmp.lt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#max(II)I"
-- tv-kinds: cond.cmp,expr.load,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.max.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#max(II)I" _root_.spec.IfIcmp.max [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IfIcmp#ne(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.IfIcmp.ne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IfIcmp#ne(II)I" _root_.spec.IfIcmp.ne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
