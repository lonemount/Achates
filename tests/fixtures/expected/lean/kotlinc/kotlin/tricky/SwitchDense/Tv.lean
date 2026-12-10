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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#dense(I)I:0" ["tricky.SwitchDenseKt#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0") "tricky.SwitchDenseKt#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0") "tricky.SwitchDenseKt#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#dense(I)I:0") "tricky.SwitchDenseKt#dense(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseAssign(I)I:0" ["tricky.SwitchDenseKt#denseAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0") "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0") "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAssign(I)I:0") "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseAtMax(I)I:0" ["tricky.SwitchDenseKt#denseAtMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0") "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0") "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMax(I)I:0") "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseAtMin(I)I:0" ["tricky.SwitchDenseKt#denseAtMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0") "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0") "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseAtMin(I)I:0") "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseHoles(I)I:0" ["tricky.SwitchDenseKt#denseHoles(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0") "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0") "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseHoles(I)I:0") "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseLong(I)J:0" ["tricky.SwitchDenseKt#denseLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0") "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J" (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J" (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0") "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseLong(I)J:0") "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseNegative(I)I:0" ["tricky.SwitchDenseKt#denseNegative(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0") "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0") "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNegative(I)I:0") "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_active_leaf "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0" ["tricky.SwitchDenseKt#denseNoDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0") "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I" (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0") "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDenseKt#denseNoDefault(I)I:0") "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I" _root_.tricky.SwitchDenseKt.dense

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I" _root_.tricky.SwitchDenseKt.denseAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I" _root_.tricky.SwitchDenseKt.denseAtMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I" _root_.tricky.SwitchDenseKt.denseAtMin

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I" _root_.tricky.SwitchDenseKt.denseHoles

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J" _root_.tricky.SwitchDenseKt.denseLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I" _root_.tricky.SwitchDenseKt.denseNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I" _root_.tricky.SwitchDenseKt.denseNoDefault

-- tv-method: "tricky.SwitchDenseKt#dense(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.dense.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#dense(I)I" _root_.tricky.SwitchDenseKt.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseAssign(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseAssign(I)I" _root_.tricky.SwitchDenseKt.denseAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseAtMax(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseAtMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMax(I)I" _root_.tricky.SwitchDenseKt.denseAtMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseAtMin(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseAtMin.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseAtMin(I)I" _root_.tricky.SwitchDenseKt.denseAtMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseHoles(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseHoles.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseHoles(I)I" _root_.tricky.SwitchDenseKt.denseHoles [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseLong(I)J"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseLong(I)J" _root_.tricky.SwitchDenseKt.denseLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseNegative(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseNegative(I)I" _root_.tricky.SwitchDenseKt.denseNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDenseKt#denseNoDefault(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDenseKt.denseNoDefault.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDenseKt#denseNoDefault(I)I" _root_.tricky.SwitchDenseKt.denseNoDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
