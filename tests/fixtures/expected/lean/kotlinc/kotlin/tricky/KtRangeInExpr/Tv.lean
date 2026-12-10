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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0" ["tricky.KtRangeInExprKt#andOfTwo(II)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0") "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0") "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#andOfTwo(II)Z:0") "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0" ["tricky.KtRangeInExprKt#flagsAdded(III)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0") "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I" (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I" (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0") "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#flagsAdded(III)I:0") "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0" ["tricky.KtRangeInExprKt#inLiteral(I)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0") "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0") "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLiteral(I)Z:0") "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0" ["tricky.KtRangeInExprKt#inLong(JJJ)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0") "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0") "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inLong(JJJ)Z:0") "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#inVariables(III)Z:0" ["tricky.KtRangeInExprKt#inVariables(III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0") "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0") "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#inVariables(III)Z:0") "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0" ["tricky.KtRangeInExprKt#notInLiteral(I)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0") "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0") "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLiteral(I)Z:0") "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#notInLong(J)Z:0" ["tricky.KtRangeInExprKt#notInLong(J)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0") "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0") "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInLong(J)Z:0") "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_active_leaf "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0" ["tricky.KtRangeInExprKt#notInVariables(III)Z"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0") "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z" (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0") "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeInExprKt#notInVariables(III)Z:0") "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_words _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z" _root_.tricky.KtRangeInExprKt.andOfTwo

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I" _root_.tricky.KtRangeInExprKt.flagsAdded

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z" _root_.tricky.KtRangeInExprKt.inLiteral

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z" _root_.tricky.KtRangeInExprKt.inLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z" _root_.tricky.KtRangeInExprKt.inVariables

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z" _root_.tricky.KtRangeInExprKt.notInLiteral

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z" _root_.tricky.KtRangeInExprKt.notInLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z" _root_.tricky.KtRangeInExprKt.notInVariables

-- tv-method: "tricky.KtRangeInExprKt#andOfTwo(II)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.andOfTwo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#andOfTwo(II)Z" _root_.tricky.KtRangeInExprKt.andOfTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#flagsAdded(III)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.flagsAdded.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#flagsAdded(III)I" _root_.tricky.KtRangeInExprKt.flagsAdded [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#inLiteral(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.inLiteral.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#inLiteral(I)Z" _root_.tricky.KtRangeInExprKt.inLiteral [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#inLong(JJJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpgt,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.inLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#inLong(JJJ)Z" _root_.tricky.KtRangeInExprKt.inLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#inVariables(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.inVariables.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#inVariables(III)Z" _root_.tricky.KtRangeInExprKt.inVariables [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#notInLiteral(I)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.notInLiteral.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#notInLiteral(I)Z" _root_.tricky.KtRangeInExprKt.notInLiteral [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#notInLong(J)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmpge,op.icmpgt,op.icmpne,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.notInLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#notInLong(J)Z" _root_.tricky.KtRangeInExprKt.notInLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeInExprKt#notInVariables(III)Z"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmpgt,op.icmpne,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.Z
-- tv-covered: yes
theorem tricky.KtRangeInExprKt.notInVariables.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeInExprKt#notInVariables(III)Z" _root_.tricky.KtRangeInExprKt.notInVariables [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
