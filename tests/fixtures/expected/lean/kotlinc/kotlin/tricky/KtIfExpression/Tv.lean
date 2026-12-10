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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#abs(I)I:0" ["tricky.KtIfExpressionKt#abs(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0") "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0") "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#abs(I)I:0") "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#asStatement(I)I:0" ["tricky.KtIfExpressionKt#asStatement(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0") "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0") "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#asStatement(I)I:0") "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#chained(I)I:0" ["tricky.KtIfExpressionKt#chained(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0") "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0") "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#chained(I)I:0") "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#inCondition(II)I:0" ["tricky.KtIfExpressionKt#inCondition(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0") "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0") "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#inCondition(II)I:0") "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#longIf(JJ)J:0" ["tricky.KtIfExpressionKt#longIf(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0") "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J" (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J" (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0") "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#longIf(JJ)J:0") "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#maxOf3(III)I:0" ["tricky.KtIfExpressionKt#maxOf3(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0") "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0") "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#maxOf3(III)I:0") "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_active_leaf "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0" ["tricky.KtIfExpressionKt#noElseUnit(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0") "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I" (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0") "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtIfExpressionKt#noElseUnit(I)I:0") "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I" _root_.tricky.KtIfExpressionKt.abs

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I" _root_.tricky.KtIfExpressionKt.asStatement

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I" _root_.tricky.KtIfExpressionKt.chained

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I" _root_.tricky.KtIfExpressionKt.inCondition

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J" _root_.tricky.KtIfExpressionKt.longIf

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I" _root_.tricky.KtIfExpressionKt.maxOf3

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I" _root_.tricky.KtIfExpressionKt.noElseUnit

-- tv-method: "tricky.KtIfExpressionKt#abs(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.abs.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#abs(I)I" _root_.tricky.KtIfExpressionKt.abs [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtIfExpressionKt#asStatement(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.asStatement.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#asStatement(I)I" _root_.tricky.KtIfExpressionKt.asStatement [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtIfExpressionKt#chained(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.chained.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#chained(I)I" _root_.tricky.KtIfExpressionKt.chained [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtIfExpressionKt#inCondition(II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.inCondition.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#inCondition(II)I" _root_.tricky.KtIfExpressionKt.inCondition [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtIfExpressionKt#longIf(JJ)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmple,op.lcmp,op.lsub,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.longIf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#longIf(JJ)J" _root_.tricky.KtIfExpressionKt.longIf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtIfExpressionKt#maxOf3(III)I"
-- tv-kinds: cond.cmp,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.maxOf3.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#maxOf3(III)I" _root_.tricky.KtIfExpressionKt.maxOf3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtIfExpressionKt#noElseUnit(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpgt,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtIfExpressionKt.noElseUnit.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtIfExpressionKt#noElseUnit(I)I" _root_.tricky.KtIfExpressionKt.noElseUnit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
