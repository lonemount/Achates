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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0" ["pitfall.PitShiftLongCount#intShlHighBit(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0") "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0") "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlHighBit(IJ)I:0") "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0" ["pitfall.PitShiftLongCount#intShlLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0") "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0") "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlLong(IJ)I:0") "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0" ["pitfall.PitShiftLongCount#intShlSignBit(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0") "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0") "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShlSignBit(IJ)I:0") "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0" ["pitfall.PitShiftLongCount#intShrLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0") "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0") "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intShrLong(IJ)I:0") "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0" ["pitfall.PitShiftLongCount#intUshrLong(IJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0") "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I" (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0") "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#intUshrLong(IJ)I:0") "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0" ["pitfall.PitShiftLongCount#longShlHighBit(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0") "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0") "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlHighBit(JJ)J:0") "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0" ["pitfall.PitShiftLongCount#longShlInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0") "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0") "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlInt(JI)J:0") "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0" ["pitfall.PitShiftLongCount#longShlLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0") "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0") "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShlLong(JJ)J:0") "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0" ["pitfall.PitShiftLongCount#longShrLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0") "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0") "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longShrLong(JJ)J:0") "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_active_leaf "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0" ["pitfall.PitShiftLongCount#longUshrLong(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0") "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J" (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0") "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitShiftLongCount#longUshrLong(JJ)J:0") "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_words _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I" _root_.pitfall.PitShiftLongCount.intShlHighBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I" _root_.pitfall.PitShiftLongCount.intShlLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I" _root_.pitfall.PitShiftLongCount.intShlSignBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I" _root_.pitfall.PitShiftLongCount.intShrLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I" _root_.pitfall.PitShiftLongCount.intUshrLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J" _root_.pitfall.PitShiftLongCount.longShlHighBit

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J" _root_.pitfall.PitShiftLongCount.longShlInt

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J" _root_.pitfall.PitShiftLongCount.longShlLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J" _root_.pitfall.PitShiftLongCount.longShrLong

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J" _root_.pitfall.PitShiftLongCount.longUshrLong

-- tv-method: "pitfall.PitShiftLongCount#intShlHighBit(IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ishl,op.l2i,op.lor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.intShlHighBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#intShlHighBit(IJ)I" _root_.pitfall.PitShiftLongCount.intShlHighBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#intShlLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ishl,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.intShlLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#intShlLong(IJ)I" _root_.pitfall.PitShiftLongCount.intShlLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#intShlSignBit(IJ)I"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.ishl,op.l2i,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.intShlSignBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#intShlSignBit(IJ)I" _root_.pitfall.PitShiftLongCount.intShlSignBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#intShrLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.ishr,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.intShrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#intShrLong(IJ)I" _root_.pitfall.PitShiftLongCount.intShrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#intUshrLong(IJ)I"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.iushr,op.l2i,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.intUshrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#intUshrLong(IJ)I" _root_.pitfall.PitShiftLongCount.intUshrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#longShlHighBit(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.conv,expr.load,op.l2i,op.lor,op.lshl,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.longShlHighBit.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#longShlHighBit(JJ)J" _root_.pitfall.PitShiftLongCount.longShlHighBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#longShlInt(JI)J"
-- tv-kinds: expr.binop,expr.load,op.lshl,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.longShlInt.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#longShlInt(JI)J" _root_.pitfall.PitShiftLongCount.longShlInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#longShlLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshl,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.longShlLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#longShlLong(JJ)J" _root_.pitfall.PitShiftLongCount.longShlLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#longShrLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lshr,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.longShrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#longShrLong(JJ)J" _root_.pitfall.PitShiftLongCount.longShrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitShiftLongCount#longUshrLong(JJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.l2i,op.lushr,place.local,stmt.return,type.J
-- tv-covered: yes
theorem pitfall.PitShiftLongCount.longUshrLong.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitShiftLongCount#longUshrLong(JJ)J" _root_.pitfall.PitShiftLongCount.longUshrLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
