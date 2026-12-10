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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_super_index (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_variant_masks (achates_tv_ir% _root_.Ir.doc "doc")

achates_tv_word_closed_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0" ["pitfall.PitBoundsMaxIndexKt#atIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0" ["pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0" ["pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I:0") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0" ["pitfall.PitBoundsMaxIndexKt#atMax([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0") "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0") "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMax([I)I:0") "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0" ["pitfall.PitBoundsMaxIndexKt#atMin([I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0") "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0") "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#atMin([I)I:0") "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0" ["pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I:0") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0" ["pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I:0") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0" ["pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#longAtMax([J)J:0") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0" ["pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0" ["pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#mulIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0" ["pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#negateIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0" ["pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V:0") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_active_leaf "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0" ["pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I" (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I:0") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_words _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") _root_.AchatesProof.Tv.ClassFacts.notValueCandidate

achates_tv_source (achates_tv_ir% _root_.Ir.doc "classes")

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.noValueRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_class_predicate (achates_tv_ir% _root_.Ir.doc "classes") (_root_.Sem.Tv.layoutRow (achates_tv_ir% _root_.Ir.doc "doc"))

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexMinus

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexPlus

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndexKt.byteAtIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndexKt.halfUnsigned

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndexKt.longAtMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.maskedIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.mulIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.negateIndex

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndexKt.storeAtMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.wrapIndex

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#atIndex([II)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.atIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexMinus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexMinus _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.isub,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.atIndexMinus.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexMinus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexMinus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexPlus _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexPlus _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.atIndexPlus.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atIndexPlus([II)I" _root_.pitfall.PitBoundsMaxIndexKt.atIndexPlus [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atMax([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atMax([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMax _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#atMax([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.atMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMax([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atMin([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMin _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#atMin([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMin _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#atMin([I)I"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.atMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#atMin([I)I" _root_.pitfall.PitBoundsMaxIndexKt.atMin [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndexKt.byteAtIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndexKt.byteAtIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I"
-- tv-kinds: expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.B,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.byteAtIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#byteAtIndex([BI)I" _root_.pitfall.PitBoundsMaxIndexKt.byteAtIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndexKt.halfUnsigned _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndexKt.halfUnsigned _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iushr,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.halfUnsigned.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#halfUnsigned([II)I" _root_.pitfall.PitBoundsMaxIndexKt.halfUnsigned [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndexKt.longAtMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndexKt.longAtMax _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J"
-- tv-kinds: expr.const,expr.load,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.J,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.longAtMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#longAtMax([J)J" _root_.pitfall.PitBoundsMaxIndexKt.longAtMax [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.maskedIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.maskedIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.maskedIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#maskedIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.maskedIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.mulIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.mulIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.mulIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#mulIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.mulIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.negateIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.negateIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I"
-- tv-kinds: cond.cmp,expr.const,expr.load,expr.unop,op.icmpge,op.ineg,place.elem,place.local,stmt.assign,stmt.check.index,stmt.check.nonnull,stmt.if,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.negateIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#negateIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.negateIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndexKt.storeAtMax _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndexKt.storeAtMax _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V"
-- tv-kinds: expr.const,place.elem,place.local,stmt.check.index,stmt.check.nonnull,stmt.return,stmt.store,type.I,type.V,type.arr,written-parameter
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.storeAtMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#storeAtMax([I)V" _root_.pitfall.PitBoundsMaxIndexKt.storeAtMax [0] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.wrapIndex _root_.Sem.Tv.Direction.forward

achates_tv_reference_direction (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.wrapIndex _root_.Sem.Tv.Direction.backward

-- tv-method: "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I"
-- tv-kinds: expr.alen,expr.binop,expr.load,op.iadd,op.irem,place.elem,place.local,stmt.assign,stmt.check.divisor,stmt.check.index,stmt.check.nonnull,stmt.return,type.I,type.arr
-- tv-covered: yes
theorem pitfall.PitBoundsMaxIndexKt.wrapIndex.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitBoundsMaxIndexKt#wrapIndex([II)I" _root_.pitfall.PitBoundsMaxIndexKt.wrapIndex [] [(.nonnull 0), (.unshared 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
