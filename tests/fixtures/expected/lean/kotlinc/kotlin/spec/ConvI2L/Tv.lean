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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#mulWide(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#negWiden(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#widen(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#widenMask(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#widenShift(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#mulWide(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#negWiden(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#widen(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#widenMask(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#widenShift(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#mulNarrow(II)J:0" ["spec.ConvI2LKt#mulNarrow(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0") "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J" (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J" (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0") "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulNarrow(II)J:0") "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#mulWide(II)J:0" ["spec.ConvI2LKt#mulWide(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0") "spec.ConvI2LKt#mulWide(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J" (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J" (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0") "spec.ConvI2LKt#mulWide(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#mulWide(II)J:0") "spec.ConvI2LKt#mulWide(II)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#negWiden(I)J:0" ["spec.ConvI2LKt#negWiden(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0") "spec.ConvI2LKt#negWiden(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J" (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J" (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0") "spec.ConvI2LKt#negWiden(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#negWiden(I)J:0") "spec.ConvI2LKt#negWiden(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#sumThenWiden(II)J:0" ["spec.ConvI2LKt#sumThenWiden(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0") "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J" (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J" (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0") "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#sumThenWiden(II)J:0") "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#widen(I)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#widen(I)J:0" ["spec.ConvI2LKt#widen(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0") "spec.ConvI2LKt#widen(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#widen(I)J") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#widen(I)J" (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#widen(I)J" (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#widen(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#widen(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#widen(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0") "spec.ConvI2LKt#widen(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widen(I)J:0") "spec.ConvI2LKt#widen(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#widen(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#widenBoth(IJ)J:0" ["spec.ConvI2LKt#widenBoth(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0") "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J" (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J" (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0") "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenBoth(IJ)J:0") "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#widenMask(I)J:0" ["spec.ConvI2LKt#widenMask(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0") "spec.ConvI2LKt#widenMask(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J" (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J" (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0") "spec.ConvI2LKt#widenMask(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenMask(I)J:0") "spec.ConvI2LKt#widenMask(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#widenShift(I)J:0" ["spec.ConvI2LKt#widenShift(I)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0") "spec.ConvI2LKt#widenShift(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J" (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J" (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0") "spec.ConvI2LKt#widenShift(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenShift(I)J:0") "spec.ConvI2LKt#widenShift(I)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J"

achates_tv_activation_root _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_active_leaf "active:spec.ConvI2LKt#widenThenSum(II)J:0" ["spec.ConvI2LKt#widenThenSum(II)J"]

achates_tv_order_key (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0") "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J" (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J" (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_reads _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_empty_reads _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_route_record _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0") "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.ConvI2LKt#widenThenSum(II)J:0") "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_words _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J" _root_.spec.ConvI2LKt.mulNarrow

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J" _root_.spec.ConvI2LKt.mulWide

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J" _root_.spec.ConvI2LKt.negWiden

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J" _root_.spec.ConvI2LKt.sumThenWiden

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#widen(I)J" _root_.spec.ConvI2LKt.widen

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J" _root_.spec.ConvI2LKt.widenBoth

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J" _root_.spec.ConvI2LKt.widenMask

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J" _root_.spec.ConvI2LKt.widenShift

achates_tv_scalar_entry _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J" _root_.spec.ConvI2LKt.widenThenSum

-- tv-method: "spec.ConvI2LKt#mulNarrow(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.imul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.mulNarrow.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#mulNarrow(II)J" _root_.spec.ConvI2LKt.mulNarrow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#mulWide(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lmul,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.mulWide.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#mulWide(II)J" _root_.spec.ConvI2LKt.mulWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#negWiden(I)J"
-- tv-kinds: expr.conv,expr.load,expr.unop,op.i2l,op.lneg,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.negWiden.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#negWiden(I)J" _root_.spec.ConvI2LKt.negWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#sumThenWiden(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.iadd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.sumThenWiden.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#sumThenWiden(II)J" _root_.spec.ConvI2LKt.sumThenWiden [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#widen(I)J"
-- tv-kinds: expr.conv,expr.load,op.i2l,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.widen.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#widen(I)J" _root_.spec.ConvI2LKt.widen [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#widenBoth(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.widenBoth.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#widenBoth(IJ)J" _root_.spec.ConvI2LKt.widenBoth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#widenMask(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.widenMask.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#widenMask(I)J" _root_.spec.ConvI2LKt.widenMask [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#widenShift(I)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.i2l,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.widenShift.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#widenShift(I)J" _root_.spec.ConvI2LKt.widenShift [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.ConvI2LKt#widenThenSum(II)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.ladd,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.ConvI2LKt.widenThenSum.tv : _root_.Sem.tv _root_.Ir.doc "spec.ConvI2LKt#widenThenSum(II)J" _root_.spec.ConvI2LKt.widenThenSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
