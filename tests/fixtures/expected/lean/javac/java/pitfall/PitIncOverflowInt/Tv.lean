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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#decr(I)I:0" ["pitfall.PitIncOverflowInt#decr(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0") "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0") "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decr(I)I:0") "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#decrWide(I)I:0" ["pitfall.PitIncOverflowInt#decrWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0") "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0") "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#decrWide(I)I:0") "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#incr(I)I:0" ["pitfall.PitIncOverflowInt#incr(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0") "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0") "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incr(I)I:0") "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#incrMax(I)I:0" ["pitfall.PitIncOverflowInt#incrMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0") "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0") "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMax(I)I:0") "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#incrMin(I)I:0" ["pitfall.PitIncOverflowInt#incrMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0") "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0") "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrMin(I)I:0") "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0" ["pitfall.PitIncOverflowInt#incrTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0") "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0") "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrTwice(I)I:0") "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#incrWide(I)I:0" ["pitfall.PitIncOverflowInt#incrWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0") "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0") "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#incrWide(I)I:0") "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowInt#postIncr(I)I:0" ["pitfall.PitIncOverflowInt#postIncr(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0") "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0") "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowInt#postIncr(I)I:0") "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I" _root_.pitfall.PitIncOverflowInt.decr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I" _root_.pitfall.PitIncOverflowInt.decrWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I" _root_.pitfall.PitIncOverflowInt.incr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I" _root_.pitfall.PitIncOverflowInt.incrMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I" _root_.pitfall.PitIncOverflowInt.incrMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I" _root_.pitfall.PitIncOverflowInt.incrTwice

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I" _root_.pitfall.PitIncOverflowInt.incrWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I" _root_.pitfall.PitIncOverflowInt.postIncr

-- tv-method: "pitfall.PitIncOverflowInt#decr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.decr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#decr(I)I" _root_.pitfall.PitIncOverflowInt.decr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#decrWide(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.decrWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#decrWide(I)I" _root_.pitfall.PitIncOverflowInt.decrWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#incr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.incr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#incr(I)I" _root_.pitfall.PitIncOverflowInt.incr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#incrMax(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.incrMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMax(I)I" _root_.pitfall.PitIncOverflowInt.incrMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#incrMin(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.incrMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#incrMin(I)I" _root_.pitfall.PitIncOverflowInt.incrMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#incrTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.incrTwice.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#incrTwice(I)I" _root_.pitfall.PitIncOverflowInt.incrTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#incrWide(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.incrWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#incrWide(I)I" _root_.pitfall.PitIncOverflowInt.incrWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowInt#postIncr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowInt.postIncr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowInt#postIncr(I)I" _root_.pitfall.PitIncOverflowInt.postIncr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
