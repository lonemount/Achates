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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#closedMax(II)I:0" ["tricky.KtRangeEmptyKt#closedMax(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0") "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0") "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#closedMax(II)I:0") "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#downToMin(I)I:0" ["tricky.KtRangeEmptyKt#downToMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0") "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0") "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#downToMin(I)I:0") "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0" ["tricky.KtRangeEmptyKt#emptyDownTo(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0") "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0") "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyDownTo(I)I:0") "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0" ["tricky.KtRangeEmptyKt#emptyUntil(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0") "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0") "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#emptyUntil(I)I:0") "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0" ["tricky.KtRangeEmptyKt#reversedBounds(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0") "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0") "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#reversedBounds(II)I:0") "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#toMax(I)I:0" ["tricky.KtRangeEmptyKt#toMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0") "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0") "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#toMax(I)I:0") "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#untilMax(I)I:0" ["tricky.KtRangeEmptyKt#untilMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0") "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0") "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMax(I)I:0") "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_active_leaf "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0" ["tricky.KtRangeEmptyKt#untilMaxLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0") "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I" (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0") "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtRangeEmptyKt#untilMaxLong(J)I:0") "tricky.KtRangeEmptyKt#untilMaxLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.closedMax.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.closedMax.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.closedMax.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.downToMin.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.downToMin.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.downToMin.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyDownTo.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.emptyDownTo.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyDownTo.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyDownTo.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.emptyDownTo.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyDownTo.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyUntil.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.emptyUntil.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyUntil.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyUntil.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.emptyUntil.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyUntil.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyUntil.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.emptyUntil.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.emptyUntil.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.reversedBounds.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.reversedBounds.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.reversedBounds.loop1
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.reversedBounds.loop2 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.reversedBounds.loop2
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.reversedBounds.loop2
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.toMax.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.toMax.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.toMax.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.untilMax.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.untilMax.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.untilMax.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.untilMaxLong.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.KtRangeEmptyKt.untilMaxLong.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtRangeEmptyKt.untilMaxLong.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I" _root_.tricky.KtRangeEmptyKt.closedMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I" _root_.tricky.KtRangeEmptyKt.downToMin

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I" _root_.tricky.KtRangeEmptyKt.emptyDownTo

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I" _root_.tricky.KtRangeEmptyKt.emptyUntil

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I" _root_.tricky.KtRangeEmptyKt.reversedBounds

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I" _root_.tricky.KtRangeEmptyKt.toMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I" _root_.tricky.KtRangeEmptyKt.untilMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I" _root_.tricky.KtRangeEmptyKt.untilMaxLong

-- tv-method: "tricky.KtRangeEmptyKt#closedMax(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.closedMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#closedMax(II)I" _root_.tricky.KtRangeEmptyKt.closedMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#downToMin(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.downToMin.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#downToMin(I)I" _root_.tricky.KtRangeEmptyKt.downToMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#emptyDownTo(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.emptyDownTo.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyDownTo(I)I" _root_.tricky.KtRangeEmptyKt.emptyDownTo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#emptyUntil(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.emptyUntil.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#emptyUntil(I)I" _root_.tricky.KtRangeEmptyKt.emptyUntil [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#reversedBounds(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.icmpgt,op.icmple,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.reversedBounds.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#reversedBounds(II)I" _root_.tricky.KtRangeEmptyKt.reversedBounds [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#toMax(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.imul,op.isub,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.toMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#toMax(I)I" _root_.tricky.KtRangeEmptyKt.toMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#untilMax(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.untilMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMax(I)I" _root_.tricky.KtRangeEmptyKt.untilMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtRangeEmptyKt#untilMaxLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.iadd,op.icmpeq,op.icmple,op.l2i,op.ladd,op.land,op.lcmp,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.KtRangeEmptyKt.untilMaxLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtRangeEmptyKt#untilMaxLong(J)I" _root_.tricky.KtRangeEmptyKt.untilMaxLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
