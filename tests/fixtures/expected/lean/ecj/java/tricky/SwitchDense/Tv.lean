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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseAssign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseHoles(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseLong(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseNegative(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseAssign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseHoles(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseLong(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseNegative(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#dense(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#dense(I)I:0" ["tricky.SwitchDense#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0") "tricky.SwitchDense#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#dense(I)I") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#dense(I)I" (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#dense(I)I" (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#dense(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0") "tricky.SwitchDense#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#dense(I)I:0") "tricky.SwitchDense#dense(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#denseAssign(I)I:0" ["tricky.SwitchDense#denseAssign(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0") "tricky.SwitchDense#denseAssign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0") "tricky.SwitchDense#denseAssign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAssign(I)I:0") "tricky.SwitchDense#denseAssign(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#denseAtMax(I)I:0" ["tricky.SwitchDense#denseAtMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0") "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0") "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMax(I)I:0") "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#denseAtMin(I)I:0" ["tricky.SwitchDense#denseAtMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0") "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0") "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseAtMin(I)I:0") "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#denseHoles(I)I:0" ["tricky.SwitchDense#denseHoles(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0") "tricky.SwitchDense#denseHoles(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0") "tricky.SwitchDense#denseHoles(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseHoles(I)I:0") "tricky.SwitchDense#denseHoles(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J"

achates_tv_active_leaf "active:tricky.SwitchDense#denseLong(I)J:0" ["tricky.SwitchDense#denseLong(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0") "tricky.SwitchDense#denseLong(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J" (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J" (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0") "tricky.SwitchDense#denseLong(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseLong(I)J:0") "tricky.SwitchDense#denseLong(I)J"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#denseNegative(I)I:0" ["tricky.SwitchDense#denseNegative(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0") "tricky.SwitchDense#denseNegative(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0") "tricky.SwitchDense#denseNegative(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNegative(I)I:0") "tricky.SwitchDense#denseNegative(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_active_leaf "active:tricky.SwitchDense#denseNoDefault(I)I:0" ["tricky.SwitchDense#denseNoDefault(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0") "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I" (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0") "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.SwitchDense#denseNoDefault(I)I:0") "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_words _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#dense(I)I" _root_.tricky.SwitchDense.dense

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I" _root_.tricky.SwitchDense.denseAssign

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I" _root_.tricky.SwitchDense.denseAtMax

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I" _root_.tricky.SwitchDense.denseAtMin

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I" _root_.tricky.SwitchDense.denseHoles

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J" _root_.tricky.SwitchDense.denseLong

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I" _root_.tricky.SwitchDense.denseNegative

achates_tv_scalar_entry _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I" _root_.tricky.SwitchDense.denseNoDefault

-- tv-method: "tricky.SwitchDense#dense(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.dense.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#dense(I)I" _root_.tricky.SwitchDense.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseAssign(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.denseAssign.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseAssign(I)I" _root_.tricky.SwitchDense.denseAssign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseAtMax(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.denseAtMax.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseAtMax(I)I" _root_.tricky.SwitchDense.denseAtMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseAtMin(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.denseAtMin.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseAtMin(I)I" _root_.tricky.SwitchDense.denseAtMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseHoles(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.denseHoles.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseHoles(I)I" _root_.tricky.SwitchDense.denseHoles [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseLong(I)J"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.SwitchDense.denseLong.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseLong(I)J" _root_.tricky.SwitchDense.denseLong [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseNegative(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.denseNegative.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseNegative(I)I" _root_.tricky.SwitchDense.denseNegative [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.SwitchDense#denseNoDefault(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.SwitchDense.denseNoDefault.tv : _root_.Sem.tv _root_.Ir.doc "tricky.SwitchDense#denseNoDefault(I)I" _root_.tricky.SwitchDense.denseNoDefault [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
