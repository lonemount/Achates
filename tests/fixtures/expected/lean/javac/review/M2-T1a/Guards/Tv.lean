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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#bothEmpty(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#breakInThen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#continueInElse(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#elseReturn(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#emptyThen(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#equalSizes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#guards(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#nestedElseIf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "review.Guards#thenBigger(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#bothEmpty(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#breakInThen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#continueInElse(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#elseReturn(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#emptyThen(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#equalSizes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#guards(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#nestedElseIf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "review.Guards#thenBigger(II)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#bothEmpty(I)I"

achates_tv_active_leaf "active:review.Guards#bothEmpty(I)I:0" ["review.Guards#bothEmpty(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0") "review.Guards#bothEmpty(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#bothEmpty(I)I") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#bothEmpty(I)I" (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#bothEmpty(I)I" (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#bothEmpty(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#bothEmpty(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#bothEmpty(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0") "review.Guards#bothEmpty(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#bothEmpty(I)I:0") "review.Guards#bothEmpty(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#bothEmpty(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#breakInThen(I)I"

achates_tv_active_leaf "active:review.Guards#breakInThen(I)I:0" ["review.Guards#breakInThen(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#breakInThen(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#breakInThen(I)I:0") "review.Guards#breakInThen(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#breakInThen(I)I") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#breakInThen(I)I" (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#breakInThen(I)I" (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#breakInThen(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#breakInThen(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#breakInThen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0") "review.Guards#breakInThen(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#breakInThen(I)I:0") "review.Guards#breakInThen(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#breakInThen(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#continueInElse(I)I"

achates_tv_active_leaf "active:review.Guards#continueInElse(I)I:0" ["review.Guards#continueInElse(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#continueInElse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#continueInElse(I)I:0") "review.Guards#continueInElse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#continueInElse(I)I") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#continueInElse(I)I" (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#continueInElse(I)I" (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#continueInElse(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#continueInElse(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#continueInElse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0") "review.Guards#continueInElse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#continueInElse(I)I:0") "review.Guards#continueInElse(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#continueInElse(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#elseReturn(I)I"

achates_tv_active_leaf "active:review.Guards#elseReturn(I)I:0" ["review.Guards#elseReturn(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#elseReturn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#elseReturn(I)I:0") "review.Guards#elseReturn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#elseReturn(I)I") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#elseReturn(I)I" (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#elseReturn(I)I" (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#elseReturn(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#elseReturn(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#elseReturn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0") "review.Guards#elseReturn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#elseReturn(I)I:0") "review.Guards#elseReturn(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#elseReturn(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#emptyThen(I)I"

achates_tv_active_leaf "active:review.Guards#emptyThen(I)I:0" ["review.Guards#emptyThen(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#emptyThen(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#emptyThen(I)I:0") "review.Guards#emptyThen(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#emptyThen(I)I") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#emptyThen(I)I" (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#emptyThen(I)I" (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#emptyThen(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#emptyThen(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#emptyThen(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0") "review.Guards#emptyThen(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#emptyThen(I)I:0") "review.Guards#emptyThen(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#emptyThen(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#equalSizes(I)I"

achates_tv_active_leaf "active:review.Guards#equalSizes(I)I:0" ["review.Guards#equalSizes(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#equalSizes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#equalSizes(I)I:0") "review.Guards#equalSizes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#equalSizes(I)I") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#equalSizes(I)I" (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#equalSizes(I)I" (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#equalSizes(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#equalSizes(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#equalSizes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0") "review.Guards#equalSizes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#equalSizes(I)I:0") "review.Guards#equalSizes(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#equalSizes(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#guards(I)I"

achates_tv_active_leaf "active:review.Guards#guards(I)I:0" ["review.Guards#guards(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#guards(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#guards(I)I:0") "review.Guards#guards(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#guards(I)I") (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#guards(I)I:0") (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#guards(I)I" (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#guards(I)I" (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#guards(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#guards(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#guards(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#guards(I)I:0") "review.Guards#guards(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#guards(I)I:0") (achates_tv_active% "active:review.Guards#guards(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#guards(I)I:0") "review.Guards#guards(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#guards(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#nestedElseIf(I)I"

achates_tv_active_leaf "active:review.Guards#nestedElseIf(I)I:0" ["review.Guards#nestedElseIf(I)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0") "review.Guards#nestedElseIf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#nestedElseIf(I)I") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#nestedElseIf(I)I" (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#nestedElseIf(I)I" (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#nestedElseIf(I)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#nestedElseIf(I)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#nestedElseIf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0") "review.Guards#nestedElseIf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#nestedElseIf(I)I:0") "review.Guards#nestedElseIf(I)I"

achates_tv_words _root_.Ir.doc "review.Guards#nestedElseIf(I)I"

achates_tv_activation_root _root_.Ir.doc "review.Guards#thenBigger(II)I"

achates_tv_active_leaf "active:review.Guards#thenBigger(II)I:0" ["review.Guards#thenBigger(II)I"]

achates_tv_order_key (achates_tv_active% "active:review.Guards#thenBigger(II)I:0") 0

achates_tv_order (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:review.Guards#thenBigger(II)I:0") "review.Guards#thenBigger(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "review.Guards#thenBigger(II)I") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_activation_included _root_.Ir.doc "review.Guards#thenBigger(II)I" (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "review.Guards#thenBigger(II)I" (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_reads _root_.Ir.doc "review.Guards#thenBigger(II)I"

achates_tv_empty_reads _root_.Ir.doc "review.Guards#thenBigger(II)I"

achates_tv_route_record _root_.Ir.doc "review.Guards#thenBigger(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0") "review.Guards#thenBigger(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:review.Guards#thenBigger(II)I:0") "review.Guards#thenBigger(II)I"

achates_tv_words _root_.Ir.doc "review.Guards#thenBigger(II)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.continueInElse.loop0 "all"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.breakInThen.loop1 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.review.Guards.breakInThen.loop1
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.review.Guards.breakInThen.loop1

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#bothEmpty(I)I" _root_.review.Guards.bothEmpty

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#breakInThen(I)I" _root_.review.Guards.breakInThen

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#continueInElse(I)I" _root_.review.Guards.continueInElse

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#elseReturn(I)I" _root_.review.Guards.elseReturn

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#emptyThen(I)I" _root_.review.Guards.emptyThen

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#equalSizes(I)I" _root_.review.Guards.equalSizes

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#guards(I)I" _root_.review.Guards.guards

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#nestedElseIf(I)I" _root_.review.Guards.nestedElseIf

achates_tv_scalar_entry _root_.Ir.doc "review.Guards#thenBigger(II)I" _root_.review.Guards.thenBigger

-- tv-method: "review.Guards#bothEmpty(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.bothEmpty.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#bothEmpty(I)I" _root_.review.Guards.bothEmpty [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#breakInThen(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.breakInThen.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#breakInThen(I)I" _root_.review.Guards.breakInThen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#continueInElse(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpeq,op.icmpge,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.continueInElse.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#continueInElse(I)I" _root_.review.Guards.continueInElse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#elseReturn(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,expr.unop,op.icmple,op.imul,op.ineg,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.elseReturn.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#elseReturn(I)I" _root_.review.Guards.elseReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#emptyThen(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmple,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.emptyThen.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#emptyThen(I)I" _root_.review.Guards.emptyThen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#equalSizes(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmple,op.isub,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.equalSizes.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#equalSizes(I)I" _root_.review.Guards.equalSizes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#guards(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpeq,op.icmpne,place.local,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.guards.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#guards(I)I" _root_.review.Guards.guards [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#nestedElseIf(I)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,op.icmpge,op.icmpne,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.nestedElseIf.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#nestedElseIf(I)I" _root_.review.Guards.nestedElseIf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "review.Guards#thenBigger(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.load,op.icmple,op.isub,place.local,stmt.assign,stmt.if,stmt.return,type.I
-- tv-covered: yes
theorem review.Guards.thenBigger.tv : _root_.Sem.tv _root_.Ir.doc "review.Guards#thenBigger(II)I" _root_.review.Guards.thenBigger [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
