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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#divConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#divMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#divZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#remConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#remMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRem#remZero(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#divConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#divMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#divZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#remConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#remMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRem#remZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#div(JJ)J"

achates_tv_active_leaf "active:spec.LongDivRem#div(JJ)J:0" ["spec.LongDivRem#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0") "spec.LongDivRem#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#div(JJ)J") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#div(JJ)J" (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#div(JJ)J" (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0") "spec.LongDivRem#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#div(JJ)J:0") "spec.LongDivRem#div(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#divConst(J)J"

achates_tv_active_leaf "active:spec.LongDivRem#divConst(J)J:0" ["spec.LongDivRem#divConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0") "spec.LongDivRem#divConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#divConst(J)J") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#divConst(J)J" (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#divConst(J)J" (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#divConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#divConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#divConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0") "spec.LongDivRem#divConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divConst(J)J:0") "spec.LongDivRem#divConst(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#divConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J"

achates_tv_active_leaf "active:spec.LongDivRem#divMinusOne(J)J:0" ["spec.LongDivRem#divMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0") "spec.LongDivRem#divMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0") "spec.LongDivRem#divMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divMinusOne(J)J:0") "spec.LongDivRem#divMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#divZero(J)J"

achates_tv_active_leaf "active:spec.LongDivRem#divZero(J)J:0" ["spec.LongDivRem#divZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0") "spec.LongDivRem#divZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#divZero(J)J") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#divZero(J)J" (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#divZero(J)J" (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#divZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#divZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#divZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0") "spec.LongDivRem#divZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#divZero(J)J:0") "spec.LongDivRem#divZero(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#divZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#rem(JJ)J"

achates_tv_active_leaf "active:spec.LongDivRem#rem(JJ)J:0" ["spec.LongDivRem#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0") "spec.LongDivRem#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#rem(JJ)J") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#rem(JJ)J" (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#rem(JJ)J" (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0") "spec.LongDivRem#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#rem(JJ)J:0") "spec.LongDivRem#rem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#remConst(J)J"

achates_tv_active_leaf "active:spec.LongDivRem#remConst(J)J:0" ["spec.LongDivRem#remConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0") "spec.LongDivRem#remConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#remConst(J)J") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#remConst(J)J" (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#remConst(J)J" (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#remConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#remConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#remConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0") "spec.LongDivRem#remConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remConst(J)J:0") "spec.LongDivRem#remConst(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#remConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J"

achates_tv_active_leaf "active:spec.LongDivRem#remMinusOne(J)J:0" ["spec.LongDivRem#remMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0") "spec.LongDivRem#remMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0") "spec.LongDivRem#remMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remMinusOne(J)J:0") "spec.LongDivRem#remMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRem#remZero(J)J"

achates_tv_active_leaf "active:spec.LongDivRem#remZero(J)J:0" ["spec.LongDivRem#remZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0") "spec.LongDivRem#remZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRem#remZero(J)J") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRem#remZero(J)J" (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRem#remZero(J)J" (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRem#remZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRem#remZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRem#remZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0") "spec.LongDivRem#remZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRem#remZero(J)J:0") "spec.LongDivRem#remZero(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRem#remZero(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#div(JJ)J" _root_.spec.LongDivRem.div

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#divConst(J)J" _root_.spec.LongDivRem.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J" _root_.spec.LongDivRem.divMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#divZero(J)J" _root_.spec.LongDivRem.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#rem(JJ)J" _root_.spec.LongDivRem.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#remConst(J)J" _root_.spec.LongDivRem.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J" _root_.spec.LongDivRem.remMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRem#remZero(J)J" _root_.spec.LongDivRem.remZero

-- tv-method: "spec.LongDivRem#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#div(JJ)J" _root_.spec.LongDivRem.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#divConst(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#divConst(J)J" _root_.spec.LongDivRem.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#divMinusOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.divMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#divMinusOne(J)J" _root_.spec.LongDivRem.divMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#divZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#divZero(J)J" _root_.spec.LongDivRem.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#rem(JJ)J" _root_.spec.LongDivRem.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#remConst(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#remConst(J)J" _root_.spec.LongDivRem.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#remMinusOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.remMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#remMinusOne(J)J" _root_.spec.LongDivRem.remMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRem#remZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRem.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRem#remZero(J)J" _root_.spec.LongDivRem.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
