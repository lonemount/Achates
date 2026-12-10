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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 9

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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0" ["pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0" ["pitfall.PitShiftLongCountKt#intShlLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0" ["pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I:0") "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0" ["pitfall.PitShiftLongCountKt#intShrLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intShrLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0" ["pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#intUshrLong(IJ)I:0") "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0" ["pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0") "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0") "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J:0") "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0" ["pitfall.PitShiftLongCountKt#longShlInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0") "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0") "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlInt(JI)J:0") "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0" ["pitfall.PitShiftLongCountKt#longShlLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShlLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0" ["pitfall.PitShiftLongCountKt#longShrLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longShrLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0" ["pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCountKt#longUshrLong(JJ)J:0") "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShlHighBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShlLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShlSignBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShrLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I" _root_.pitfall.PitShiftLongCountKt.intUshrLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J" _root_.pitfall.PitShiftLongCountKt.longShlHighBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J" _root_.pitfall.PitShiftLongCountKt.longShlInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J" _root_.pitfall.PitShiftLongCountKt.longShlLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J" _root_.pitfall.PitShiftLongCountKt.longShrLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J" _root_.pitfall.PitShiftLongCountKt.longUshrLong

-- tv-method: "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ishl,op.l2i,op.lor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.intShlHighBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlHighBit(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShlHighBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#intShlLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ishl,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.intShlLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlLong(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShlLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ishl,op.l2i,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.intShlSignBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShlSignBit(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShlSignBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#intShrLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ishr,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.intShrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#intShrLong(IJ)I" _root_.pitfall.PitShiftLongCountKt.intShrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iushr,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.intUshrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#intUshrLong(IJ)I" _root_.pitfall.PitShiftLongCountKt.intUshrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lor,op.lshl,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.longShlHighBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlHighBit(JJ)J" _root_.pitfall.PitShiftLongCountKt.longShlHighBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#longShlInt(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.longShlInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlInt(JI)J" _root_.pitfall.PitShiftLongCountKt.longShlInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#longShlLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshl,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.longShlLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShlLong(JJ)J" _root_.pitfall.PitShiftLongCountKt.longShlLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#longShrLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshr,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.longShrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#longShrLong(JJ)J" _root_.pitfall.PitShiftLongCountKt.longShrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCountKt.longUshrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCountKt#longUshrLong(JJ)J" _root_.pitfall.PitShiftLongCountKt.longUshrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
