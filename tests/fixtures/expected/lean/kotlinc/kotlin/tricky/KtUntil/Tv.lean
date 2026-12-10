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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtUntilKt#countUntil(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtUntilKt#untilLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtUntilKt#untilVar(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtUntilKt#countUntil(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtUntilKt#untilLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtUntilKt#untilVar(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I"

achates_tv_active_leaf "active:tricky.KtUntilKt#countUntil(I)I:0" ["tricky.KtUntilKt#countUntil(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0") "tricky.KtUntilKt#countUntil(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I" (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I" (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0") "tricky.KtUntilKt#countUntil(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#countUntil(I)I:0") "tricky.KtUntilKt#countUntil(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_active_leaf "active:tricky.KtUntilKt#nestedUntil(II)I:0" ["tricky.KtUntilKt#nestedUntil(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0") "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I" (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I" (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0") "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#nestedUntil(II)I:0") "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_active_leaf "active:tricky.KtUntilKt#sumUntil(I)I:0" ["tricky.KtUntilKt#sumUntil(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0") "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I" (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I" (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0") "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#sumUntil(I)I:0") "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_active_leaf "active:tricky.KtUntilKt#untilExpr(I)I:0" ["tricky.KtUntilKt#untilExpr(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0") "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I" (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I" (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0") "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilExpr(I)I:0") "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J"

achates_tv_active_leaf "active:tricky.KtUntilKt#untilLong(J)J:0" ["tricky.KtUntilKt#untilLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0") "tricky.KtUntilKt#untilLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J" (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J" (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0") "tricky.KtUntilKt#untilLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilLong(J)J:0") "tricky.KtUntilKt#untilLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I"

achates_tv_active_leaf "active:tricky.KtUntilKt#untilVar(II)I:0" ["tricky.KtUntilKt#untilVar(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0") "tricky.KtUntilKt#untilVar(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I" (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I" (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0") "tricky.KtUntilKt#untilVar(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtUntilKt#untilVar(II)I:0") "tricky.KtUntilKt#untilVar(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.countUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.countUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.countUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.nestedUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.nestedUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.nestedUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.nestedUntil.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.nestedUntil.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.nestedUntil.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.sumUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.sumUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.sumUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.untilExpr.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.untilExpr.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.untilExpr.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.untilLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.untilLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.untilLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.untilVar.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtUntilKt.untilVar.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtUntilKt.untilVar.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I" _root_.tricky.KtUntilKt.countUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I" _root_.tricky.KtUntilKt.nestedUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I" _root_.tricky.KtUntilKt.sumUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I" _root_.tricky.KtUntilKt.untilExpr

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J" _root_.tricky.KtUntilKt.untilLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I" _root_.tricky.KtUntilKt.untilVar

-- tv-method: "tricky.KtUntilKt#countUntil(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtUntilKt.countUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtUntilKt#countUntil(I)I" _root_.tricky.KtUntilKt.countUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtUntilKt#nestedUntil(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtUntilKt.nestedUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtUntilKt#nestedUntil(II)I" _root_.tricky.KtUntilKt.nestedUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtUntilKt#sumUntil(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtUntilKt.sumUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtUntilKt#sumUntil(I)I" _root_.tricky.KtUntilKt.sumUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtUntilKt#untilExpr(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtUntilKt.untilExpr.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtUntilKt#untilExpr(I)I" _root_.tricky.KtUntilKt.untilExpr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtUntilKt#untilLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtUntilKt.untilLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtUntilKt#untilLong(J)J" _root_.tricky.KtUntilKt.untilLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtUntilKt#untilVar(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtUntilKt.untilVar.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtUntilKt#untilVar(II)I" _root_.tricky.KtUntilKt.untilVar [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
