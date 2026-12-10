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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#step2(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#step3(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#step2(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#step3(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I"

achates_tv_active_leaf "active:tricky.LoopStepNKt#step2(I)I:0" ["tricky.LoopStepNKt#step2(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0") "tricky.LoopStepNKt#step2(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0") "tricky.LoopStepNKt#step2(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step2(I)I:0") "tricky.LoopStepNKt#step2(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I"

achates_tv_active_leaf "active:tricky.LoopStepNKt#step3(I)I:0" ["tricky.LoopStepNKt#step3(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0") "tricky.LoopStepNKt#step3(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0") "tricky.LoopStepNKt#step3(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#step3(I)I:0") "tricky.LoopStepNKt#step3(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_active_leaf "active:tricky.LoopStepNKt#stepBy(II)I:0" ["tricky.LoopStepNKt#stepBy(II)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0") "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I" (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I" (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0") "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepBy(II)I:0") "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_active_leaf "active:tricky.LoopStepNKt#stepDown(I)I:0" ["tricky.LoopStepNKt#stepDown(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0") "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0") "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepDown(I)I:0") "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_active_leaf "active:tricky.LoopStepNKt#stepLong(J)J:0" ["tricky.LoopStepNKt#stepLong(J)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0") "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J" (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J" (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0") "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#stepLong(J)J:0") "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_active_leaf "active:tricky.LoopStepNKt#untilOverflow(I)I:0" ["tricky.LoopStepNKt#untilOverflow(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0") "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I" (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0") "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflow(I)I:0") "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_active_leaf "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0" ["tricky.LoopStepNKt#untilOverflowLong(J)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0") "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I" (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I" (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_reads _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_route_record _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0") "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.LoopStepNKt#untilOverflowLong(J)I:0") "tricky.LoopStepNKt#untilOverflowLong(J)I"

achates_tv_words _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I"
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.step2.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.step2.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.step2.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.step3.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.step3.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.step3.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.stepBy.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.stepBy.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.stepBy.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.stepDown.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.stepDown.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.stepDown.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.stepLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.stepLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.stepLong.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.untilOverflow.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.untilOverflow.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.untilOverflow.loop0
achates_tv_singleton_component (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.untilOverflowLong.loop0 "loop"
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") ? _root_.tricky.LoopStepNKt.untilOverflowLong.loop0
achates_tv_singleton_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.LoopStepNKt.untilOverflowLong.loop0

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I" _root_.tricky.LoopStepNKt.step2

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I" _root_.tricky.LoopStepNKt.step3

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I" _root_.tricky.LoopStepNKt.stepBy

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I" _root_.tricky.LoopStepNKt.stepDown

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J" _root_.tricky.LoopStepNKt.stepLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I" _root_.tricky.LoopStepNKt.untilOverflow

achates_tv_scalar_entry _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I" _root_.tricky.LoopStepNKt.untilOverflowLong

-- tv-method: "tricky.LoopStepNKt#step2(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopStepNKt.step2.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#step2(I)I" _root_.tricky.LoopStepNKt.step2 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopStepNKt#step3(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.imul,op.ixor,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopStepNKt.step3.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#step3(I)I" _root_.tricky.LoopStepNKt.step3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopStepNKt#stepBy(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopStepNKt.stepBy.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#stepBy(II)I" _root_.tricky.LoopStepNKt.stepBy [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopStepNKt#stepDown(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmple,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopStepNKt.stepDown.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#stepDown(I)I" _root_.tricky.LoopStepNKt.stepDown [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopStepNKt#stepLong(J)J"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.icmpge,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopStepNKt.stepLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#stepLong(J)J" _root_.tricky.LoopStepNKt.stepLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopStepNKt#untilOverflow(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I
-- tv-covered: yes
theorem tricky.LoopStepNKt.untilOverflow.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#untilOverflow(I)I" _root_.tricky.LoopStepNKt.untilOverflow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.LoopStepNKt#untilOverflowLong(J)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmplt,op.ladd,op.lcmp,place.local,stmt.assign,stmt.break,stmt.if,stmt.loop,stmt.return,type.I,type.J
-- tv-covered: yes
theorem tricky.LoopStepNKt.untilOverflowLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.LoopStepNKt#untilOverflowLong(J)I" _root_.tricky.LoopStepNKt.untilOverflowLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
