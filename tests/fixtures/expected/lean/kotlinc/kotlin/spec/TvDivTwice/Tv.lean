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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#constant(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#twice(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#constant(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#twice(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#constant(I)I:0" ["spec.TvDivTwiceKt#constant(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0") "spec.TvDivTwiceKt#constant(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I" (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I" (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0") "spec.TvDivTwiceKt#constant(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#constant(I)I:0") "spec.TvDivTwiceKt#constant(I)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#guarded(II)I:0" ["spec.TvDivTwiceKt#guarded(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0") "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I" (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I" (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0") "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#guarded(II)I:0") "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#thrice(II)I:0" ["spec.TvDivTwiceKt#thrice(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0") "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I" (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I" (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0") "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#thrice(II)I:0") "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#twice(III)I:0" ["spec.TvDivTwiceKt#twice(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0") "spec.TvDivTwiceKt#twice(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I" (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I" (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0") "spec.TvDivTwiceKt#twice(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twice(III)I:0") "spec.TvDivTwiceKt#twice(III)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#two(IIII)I:0" ["spec.TvDivTwiceKt#two(IIII)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0") "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I" (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I" (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0") "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#two(IIII)I:0") "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0" ["spec.TvDivTwiceKt#twoLong(JJJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0") "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J" (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J" (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0") "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#twoLong(JJJJ)J:0") "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_active_leaf "active:spec.TvDivTwiceKt#viaCond(II)I:0" ["spec.TvDivTwiceKt#viaCond(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0") "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I" (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I" (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0") "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvDivTwiceKt#viaCond(II)I:0") "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_words _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I" _root_.spec.TvDivTwiceKt.constant

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I" _root_.spec.TvDivTwiceKt.guarded

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I" _root_.spec.TvDivTwiceKt.thrice

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I" _root_.spec.TvDivTwiceKt.twice

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I" _root_.spec.TvDivTwiceKt.two

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J" _root_.spec.TvDivTwiceKt.twoLong

achates_tv_scalar_entry _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I" _root_.spec.TvDivTwiceKt.viaCond

-- tv-method: "spec.TvDivTwiceKt#constant(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.idiv,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwiceKt.constant.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#constant(I)I" _root_.spec.TvDivTwiceKt.constant [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwiceKt#guarded(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpgt,op.icmpne,op.idiv,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwiceKt.guarded.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#guarded(II)I" _root_.spec.TvDivTwiceKt.guarded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwiceKt#thrice(II)I"
-- tv-kinds: expr.binop,expr.load,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwiceKt.thrice.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#thrice(II)I" _root_.spec.TvDivTwiceKt.thrice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwiceKt#twice(III)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,op.irem,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwiceKt.twice.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#twice(III)I" _root_.spec.TvDivTwiceKt.twice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwiceKt#two(IIII)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwiceKt.two.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#two(IIII)I" _root_.spec.TvDivTwiceKt.two [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwiceKt#twoLong(JJJJ)J"
-- tv-kinds: expr.binop,expr.load,op.ldiv,op.lrem,op.lsub,place.local,stmt.check.divisor,stmt.return,type.J
-- tv-covered: yes
theorem spec.TvDivTwiceKt.twoLong.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#twoLong(JJJJ)J" _root_.spec.TvDivTwiceKt.twoLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvDivTwiceKt#viaCond(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.idiv,op.irem,place.local,stmt.assign,stmt.check.divisor,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvDivTwiceKt.viaCond.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvDivTwiceKt#viaCond(II)I" _root_.spec.TvDivTwiceKt.viaCond [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
