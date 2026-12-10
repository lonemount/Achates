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

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 10

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 11

achates_tv_order_key (achates_tv_ir% _root_.Ir.doc "methods") 12

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 12 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0" ["pitfall.PitBoundsMaxIndex#atIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0") "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0") "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndex([II)I:0") "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0" ["pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexMinus([II)I:0") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0" ["pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atIndexPlus([II)I:0") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0" ["pitfall.PitBoundsMaxIndex#atMax([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0") "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0") "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMax([I)I:0") "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0" ["pitfall.PitBoundsMaxIndex#atMin([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0") "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0") "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#atMin([I)I:0") "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0" ["pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I:0") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0" ["pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#halfUnsigned([II)I:0") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0" ["pitfall.PitBoundsMaxIndex#longAtMax([J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0") "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0") "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#longAtMax([J)J:0") "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0" ["pitfall.PitBoundsMaxIndex#maskedIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#maskedIndex([II)I:0") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0" ["pitfall.PitBoundsMaxIndex#mulIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0") "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0") "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#mulIndex([II)I:0") "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0" ["pitfall.PitBoundsMaxIndex#negateIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0") "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0") "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#negateIndex([II)I:0") "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0" ["pitfall.PitBoundsMaxIndex#storeAtMax([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#storeAtMax([I)V:0") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0" ["pitfall.PitBoundsMaxIndex#wrapIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndex#wrapIndex([II)I:0") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexMinus

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexPlus

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I" _root_.pitfall.PitBoundsMaxIndex.atMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I" _root_.pitfall.PitBoundsMaxIndex.atMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndex.byteAtIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndex.halfUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndex.longAtMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.maskedIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.mulIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.negateIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndex.storeAtMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.wrapIndex

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#atIndex([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.atIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexMinus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexMinus _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.atIndexMinus.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexMinus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexPlus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexPlus _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.atIndexPlus.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndex.atIndexPlus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atMax([I)I" _root_.pitfall.PitBoundsMaxIndex.atMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atMax([I)I" _root_.pitfall.PitBoundsMaxIndex.atMax _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#atMax([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.atMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMax([I)I" _root_.pitfall.PitBoundsMaxIndex.atMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atMin([I)I" _root_.pitfall.PitBoundsMaxIndex.atMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#atMin([I)I" _root_.pitfall.PitBoundsMaxIndex.atMin _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#atMin([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.atMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#atMin([I)I" _root_.pitfall.PitBoundsMaxIndex.atMin [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndex.byteAtIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndex.byteAtIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.byteAtIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndex.byteAtIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndex.halfUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndex.halfUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.halfUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndex.halfUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndex.longAtMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndex.longAtMax _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#longAtMax([J)J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.longAtMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndex.longAtMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.maskedIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.maskedIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#maskedIndex([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.maskedIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.maskedIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.mulIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.mulIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#mulIndex([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.mulIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.mulIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.negateIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.negateIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#negateIndex([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.negateIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.negateIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndex.storeAtMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndex.storeAtMax _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#storeAtMax([I)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.storeAtMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndex.storeAtMax [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.wrapIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndex#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.wrapIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndex#wrapIndex([II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,op.irem,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndex.wrapIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndex#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndex.wrapIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
