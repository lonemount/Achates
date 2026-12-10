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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#div(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#divConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#divMinusOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#divZero(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#rem(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#remConst(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#remMinusOne(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntDivRem#remZero(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#div(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#divConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#divMinusOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#divZero(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#rem(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#remConst(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#remMinusOne(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntDivRem#remZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#div(II)I"

achates_tv_active_leaf "active:spec.IntDivRem#div(II)I:0" ["spec.IntDivRem#div(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#div(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#div(II)I:0") "spec.IntDivRem#div(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#div(II)I") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#div(II)I" (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#div(II)I" (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#div(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#div(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#div(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0") "spec.IntDivRem#div(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#div(II)I:0") "spec.IntDivRem#div(II)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#div(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#divConst(I)I"

achates_tv_active_leaf "active:spec.IntDivRem#divConst(I)I:0" ["spec.IntDivRem#divConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0") "spec.IntDivRem#divConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#divConst(I)I") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#divConst(I)I" (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#divConst(I)I" (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#divConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#divConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#divConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0") "spec.IntDivRem#divConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divConst(I)I:0") "spec.IntDivRem#divConst(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#divConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I"

achates_tv_active_leaf "active:spec.IntDivRem#divMinusOne(I)I:0" ["spec.IntDivRem#divMinusOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0") "spec.IntDivRem#divMinusOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0") "spec.IntDivRem#divMinusOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divMinusOne(I)I:0") "spec.IntDivRem#divMinusOne(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#divZero(I)I"

achates_tv_active_leaf "active:spec.IntDivRem#divZero(I)I:0" ["spec.IntDivRem#divZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0") "spec.IntDivRem#divZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#divZero(I)I") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#divZero(I)I" (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#divZero(I)I" (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#divZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#divZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#divZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0") "spec.IntDivRem#divZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#divZero(I)I:0") "spec.IntDivRem#divZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#divZero(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#rem(II)I"

achates_tv_active_leaf "active:spec.IntDivRem#rem(II)I:0" ["spec.IntDivRem#rem(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0") "spec.IntDivRem#rem(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#rem(II)I") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#rem(II)I" (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#rem(II)I" (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#rem(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#rem(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#rem(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0") "spec.IntDivRem#rem(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#rem(II)I:0") "spec.IntDivRem#rem(II)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#rem(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#remConst(I)I"

achates_tv_active_leaf "active:spec.IntDivRem#remConst(I)I:0" ["spec.IntDivRem#remConst(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0") "spec.IntDivRem#remConst(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#remConst(I)I") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#remConst(I)I" (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#remConst(I)I" (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#remConst(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#remConst(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#remConst(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0") "spec.IntDivRem#remConst(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remConst(I)I:0") "spec.IntDivRem#remConst(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#remConst(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I"

achates_tv_active_leaf "active:spec.IntDivRem#remMinusOne(I)I:0" ["spec.IntDivRem#remMinusOne(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0") "spec.IntDivRem#remMinusOne(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I" (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0") "spec.IntDivRem#remMinusOne(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remMinusOne(I)I:0") "spec.IntDivRem#remMinusOne(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntDivRem#remZero(I)I"

achates_tv_active_leaf "active:spec.IntDivRem#remZero(I)I:0" ["spec.IntDivRem#remZero(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0") "spec.IntDivRem#remZero(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntDivRem#remZero(I)I") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntDivRem#remZero(I)I" (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntDivRem#remZero(I)I" (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntDivRem#remZero(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntDivRem#remZero(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntDivRem#remZero(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0") "spec.IntDivRem#remZero(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntDivRem#remZero(I)I:0") "spec.IntDivRem#remZero(I)I"

achates_tv_words _root_.Ir.doc "spec.IntDivRem#remZero(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#div(II)I" _root_.spec.IntDivRem.div

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#divConst(I)I" _root_.spec.IntDivRem.divConst

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I" _root_.spec.IntDivRem.divMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#divZero(I)I" _root_.spec.IntDivRem.divZero

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#rem(II)I" _root_.spec.IntDivRem.rem

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#remConst(I)I" _root_.spec.IntDivRem.remConst

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I" _root_.spec.IntDivRem.remMinusOne

achates_tv_scalar_entry _root_.Ir.doc "spec.IntDivRem#remZero(I)I" _root_.spec.IntDivRem.remZero

-- tv-method: "spec.IntDivRem#div(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.div.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#div(II)I" _root_.spec.IntDivRem.div [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#divConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.divConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#divConst(I)I" _root_.spec.IntDivRem.divConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#divMinusOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.divMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#divMinusOne(I)I" _root_.spec.IntDivRem.divMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#divZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.divZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#divZero(I)I" _root_.spec.IntDivRem.divZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#rem(II)I"
-- tv-kinds: expr.binop,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.rem.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#rem(II)I" _root_.spec.IntDivRem.rem [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#remConst(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.remConst.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#remConst(I)I" _root_.spec.IntDivRem.remConst [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#remMinusOne(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.remMinusOne.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#remMinusOne(I)I" _root_.spec.IntDivRem.remMinusOne [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntDivRem#remZero(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntDivRem.remZero.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntDivRem#remZero(I)I" _root_.spec.IntDivRem.remZero [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
