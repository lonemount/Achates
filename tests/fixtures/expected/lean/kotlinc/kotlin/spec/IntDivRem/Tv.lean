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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#divConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#divZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#remConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRemKt#remZero(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#divConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#divZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#remConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRemKt#remZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#div(II)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#div(II)I:0" ["spec.IntDivRemKt#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0") "spec.IntDivRemKt#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#div(II)I") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#div(II)I" (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#div(II)I" (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0") "spec.IntDivRemKt#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#div(II)I:0") "spec.IntDivRemKt#div(II)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#divConst(I)I:0" ["spec.IntDivRemKt#divConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0") "spec.IntDivRemKt#divConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I" (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I" (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0") "spec.IntDivRemKt#divConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divConst(I)I:0") "spec.IntDivRemKt#divConst(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#divMinusOne(I)I:0" ["spec.IntDivRemKt#divMinusOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0") "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0") "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divMinusOne(I)I:0") "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#divZero(I)I:0" ["spec.IntDivRemKt#divZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0") "spec.IntDivRemKt#divZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I" (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I" (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0") "spec.IntDivRemKt#divZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#divZero(I)I:0") "spec.IntDivRemKt#divZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#rem(II)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#rem(II)I:0" ["spec.IntDivRemKt#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0") "spec.IntDivRemKt#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#rem(II)I") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#rem(II)I" (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#rem(II)I" (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#rem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0") "spec.IntDivRemKt#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#rem(II)I:0") "spec.IntDivRemKt#rem(II)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#remConst(I)I:0" ["spec.IntDivRemKt#remConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0") "spec.IntDivRemKt#remConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I" (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I" (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0") "spec.IntDivRemKt#remConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remConst(I)I:0") "spec.IntDivRemKt#remConst(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#remMinusOne(I)I:0" ["spec.IntDivRemKt#remMinusOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0") "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0") "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remMinusOne(I)I:0") "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I"

achates_tv_active_leaf "active:spec.IntDivRemKt#remZero(I)I:0" ["spec.IntDivRemKt#remZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0") "spec.IntDivRemKt#remZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I" (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I" (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0") "spec.IntDivRemKt#remZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRemKt#remZero(I)I:0") "spec.IntDivRemKt#remZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#div(II)I" _root_.spec.IntDivRemKt.div

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I" _root_.spec.IntDivRemKt.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I" _root_.spec.IntDivRemKt.divMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I" _root_.spec.IntDivRemKt.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#rem(II)I" _root_.spec.IntDivRemKt.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I" _root_.spec.IntDivRemKt.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I" _root_.spec.IntDivRemKt.remMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I" _root_.spec.IntDivRemKt.remZero

-- tv-method: "spec.IntDivRemKt#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#div(II)I" _root_.spec.IntDivRemKt.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#divConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#divConst(I)I" _root_.spec.IntDivRemKt.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#divMinusOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.divMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#divMinusOne(I)I" _root_.spec.IntDivRemKt.divMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#divZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#divZero(I)I" _root_.spec.IntDivRemKt.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#rem(II)I" _root_.spec.IntDivRemKt.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#remConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#remConst(I)I" _root_.spec.IntDivRemKt.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#remMinusOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.remMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#remMinusOne(I)I" _root_.spec.IntDivRemKt.remMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRemKt#remZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRemKt.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRemKt#remZero(I)I" _root_.spec.IntDivRemKt.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
