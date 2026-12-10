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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#constant(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#dropped(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#guarded(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#mixed(IJI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#thrice(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#twice(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#two(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwice#viaCond(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#constant(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#dropped(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#guarded(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#mixed(IJI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#thrice(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#twice(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#two(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwice#viaCond(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#constant(I)I"

achates_tv_active_leaf "active:spec.TvDivTwice#constant(I)I:0" ["spec.TvDivTwice#constant(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0") "spec.TvDivTwice#constant(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#constant(I)I") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#constant(I)I" (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#constant(I)I" (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#constant(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#constant(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#constant(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0") "spec.TvDivTwice#constant(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#constant(I)I:0") "spec.TvDivTwice#constant(I)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#constant(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#dropped(II)I"

achates_tv_active_leaf "active:spec.TvDivTwice#dropped(II)I:0" ["spec.TvDivTwice#dropped(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0") "spec.TvDivTwice#dropped(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#dropped(II)I") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#dropped(II)I" (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#dropped(II)I" (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#dropped(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#dropped(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#dropped(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0") "spec.TvDivTwice#dropped(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#dropped(II)I:0") "spec.TvDivTwice#dropped(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#dropped(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#guarded(II)I"

achates_tv_active_leaf "active:spec.TvDivTwice#guarded(II)I:0" ["spec.TvDivTwice#guarded(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0") "spec.TvDivTwice#guarded(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#guarded(II)I") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#guarded(II)I" (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#guarded(II)I" (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#guarded(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#guarded(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#guarded(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0") "spec.TvDivTwice#guarded(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#guarded(II)I:0") "spec.TvDivTwice#guarded(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#guarded(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I"

achates_tv_active_leaf "active:spec.TvDivTwice#mixed(IJI)I:0" ["spec.TvDivTwice#mixed(IJI)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0") "spec.TvDivTwice#mixed(IJI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I" (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I" (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0") "spec.TvDivTwice#mixed(IJI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#mixed(IJI)I:0") "spec.TvDivTwice#mixed(IJI)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#thrice(II)I"

achates_tv_active_leaf "active:spec.TvDivTwice#thrice(II)I:0" ["spec.TvDivTwice#thrice(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0") "spec.TvDivTwice#thrice(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#thrice(II)I") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#thrice(II)I" (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#thrice(II)I" (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#thrice(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#thrice(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#thrice(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0") "spec.TvDivTwice#thrice(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#thrice(II)I:0") "spec.TvDivTwice#thrice(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#thrice(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#twice(III)I"

achates_tv_active_leaf "active:spec.TvDivTwice#twice(III)I:0" ["spec.TvDivTwice#twice(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0") "spec.TvDivTwice#twice(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#twice(III)I") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#twice(III)I" (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#twice(III)I" (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#twice(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#twice(III)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#twice(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0") "spec.TvDivTwice#twice(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twice(III)I:0") "spec.TvDivTwice#twice(III)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#twice(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#two(IIII)I"

achates_tv_active_leaf "active:spec.TvDivTwice#two(IIII)I:0" ["spec.TvDivTwice#two(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0") "spec.TvDivTwice#two(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#two(IIII)I") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#two(IIII)I" (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#two(IIII)I" (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#two(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#two(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#two(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0") "spec.TvDivTwice#two(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#two(IIII)I:0") "spec.TvDivTwice#two(IIII)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#two(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_active_leaf "active:spec.TvDivTwice#twoLong(JJJJ)J:0" ["spec.TvDivTwice#twoLong(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0") "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J" (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J" (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0") "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#twoLong(JJJJ)J:0") "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I"

achates_tv_active_leaf "active:spec.TvDivTwice#viaCond(II)I:0" ["spec.TvDivTwice#viaCond(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0") "spec.TvDivTwice#viaCond(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I" (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I" (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0") "spec.TvDivTwice#viaCond(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwice#viaCond(II)I:0") "spec.TvDivTwice#viaCond(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#constant(I)I" _root_.spec.TvDivTwice.constant

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#dropped(II)I" _root_.spec.TvDivTwice.dropped

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#guarded(II)I" _root_.spec.TvDivTwice.guarded

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I" _root_.spec.TvDivTwice.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#thrice(II)I" _root_.spec.TvDivTwice.thrice

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#twice(III)I" _root_.spec.TvDivTwice.twice

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#two(IIII)I" _root_.spec.TvDivTwice.two

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J" _root_.spec.TvDivTwice.twoLong

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I" _root_.spec.TvDivTwice.viaCond

-- tv-method: "spec.TvDivTwice#constant(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.constant.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#constant(I)I" _root_.spec.TvDivTwice.constant [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#dropped(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.dropped.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#dropped(II)I" _root_.spec.TvDivTwice.dropped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#guarded(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.icmpne,op.idiv,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.guarded.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#guarded(II)I" _root_.spec.TvDivTwice.guarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#mixed(IJI)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.idiv,op.l2i,op.ladd,op.ldiv,place.local,stmt.check.divisor,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.TvDivTwice.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#mixed(IJI)I" _root_.spec.TvDivTwice.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#thrice(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.thrice.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#thrice(II)I" _root_.spec.TvDivTwice.thrice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#twice(III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#twice(III)I" _root_.spec.TvDivTwice.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#two(IIII)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.two.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#two(IIII)I" _root_.spec.TvDivTwice.two [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#twoLong(JJJJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,op.lrem,op.lsub,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvDivTwice.twoLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#twoLong(JJJJ)J" _root_.spec.TvDivTwice.twoLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwice#viaCond(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.idiv,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwice.viaCond.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwice#viaCond(II)I" _root_.spec.TvDivTwice.viaCond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
