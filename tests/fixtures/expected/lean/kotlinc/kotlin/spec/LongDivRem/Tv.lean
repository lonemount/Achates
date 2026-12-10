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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#div(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#divConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#divZero(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#rem(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#remConst(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongDivRemKt#remZero(J)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#div(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#divConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#divZero(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#rem(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#remConst(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongDivRemKt#remZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#div(JJ)J:0" ["spec.LongDivRemKt#div(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0") "spec.LongDivRemKt#div(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J" (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J" (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0") "spec.LongDivRemKt#div(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#div(JJ)J:0") "spec.LongDivRemKt#div(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#divConst(J)J:0" ["spec.LongDivRemKt#divConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0") "spec.LongDivRemKt#divConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J" (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J" (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0") "spec.LongDivRemKt#divConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divConst(J)J:0") "spec.LongDivRemKt#divConst(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#divMinusOne(J)J:0" ["spec.LongDivRemKt#divMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0") "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0") "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divMinusOne(J)J:0") "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#divZero(J)J:0" ["spec.LongDivRemKt#divZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0") "spec.LongDivRemKt#divZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J" (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J" (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0") "spec.LongDivRemKt#divZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#divZero(J)J:0") "spec.LongDivRemKt#divZero(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#rem(JJ)J:0" ["spec.LongDivRemKt#rem(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0") "spec.LongDivRemKt#rem(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J" (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J" (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0") "spec.LongDivRemKt#rem(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#rem(JJ)J:0") "spec.LongDivRemKt#rem(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#remConst(J)J:0" ["spec.LongDivRemKt#remConst(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0") "spec.LongDivRemKt#remConst(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J" (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J" (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0") "spec.LongDivRemKt#remConst(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remConst(J)J:0") "spec.LongDivRemKt#remConst(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#remMinusOne(J)J:0" ["spec.LongDivRemKt#remMinusOne(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0") "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J" (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0") "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remMinusOne(J)J:0") "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J"

achates_tv_active_leaf "active:spec.LongDivRemKt#remZero(J)J:0" ["spec.LongDivRemKt#remZero(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0") "spec.LongDivRemKt#remZero(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J" (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J" (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0") "spec.LongDivRemKt#remZero(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongDivRemKt#remZero(J)J:0") "spec.LongDivRemKt#remZero(J)J"

achates_tv_words _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J" _root_.spec.LongDivRemKt.div

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J" _root_.spec.LongDivRemKt.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J" _root_.spec.LongDivRemKt.divMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J" _root_.spec.LongDivRemKt.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J" _root_.spec.LongDivRemKt.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J" _root_.spec.LongDivRemKt.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J" _root_.spec.LongDivRemKt.remMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J" _root_.spec.LongDivRemKt.remZero

-- tv-method: "spec.LongDivRemKt#div(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#div(JJ)J" _root_.spec.LongDivRemKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#divConst(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#divConst(J)J" _root_.spec.LongDivRemKt.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#divMinusOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.divMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#divMinusOne(J)J" _root_.spec.LongDivRemKt.divMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#divZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#divZero(J)J" _root_.spec.LongDivRemKt.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#rem(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#rem(JJ)J" _root_.spec.LongDivRemKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#remConst(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#remConst(J)J" _root_.spec.LongDivRemKt.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#remMinusOne(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.remMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#remMinusOne(J)J" _root_.spec.LongDivRemKt.remMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongDivRemKt#remZero(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lrem,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongDivRemKt.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongDivRemKt#remZero(J)J" _root_.spec.LongDivRemKt.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
