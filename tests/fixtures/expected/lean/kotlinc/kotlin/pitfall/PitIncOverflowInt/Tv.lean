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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#decr(I)I:0" ["pitfall.PitIncOverflowIntKt#decr(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0") "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0") "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decr(I)I:0") "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0" ["pitfall.PitIncOverflowIntKt#decrWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0") "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0") "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#decrWide(I)I:0") "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#incr(I)I:0" ["pitfall.PitIncOverflowIntKt#incr(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0") "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0") "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incr(I)I:0") "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0" ["pitfall.PitIncOverflowIntKt#incrMax(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0") "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0") "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMax(I)I:0") "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0" ["pitfall.PitIncOverflowIntKt#incrMin(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0") "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0") "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrMin(I)I:0") "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0" ["pitfall.PitIncOverflowIntKt#incrTwice(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0") "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0") "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrTwice(I)I:0") "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0" ["pitfall.PitIncOverflowIntKt#incrWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0") "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0") "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#incrWide(I)I:0") "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_active_leaf "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0" ["pitfall.PitIncOverflowIntKt#postIncr(I)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0") "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I" (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0") "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitIncOverflowIntKt#postIncr(I)I:0") "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_words _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I" _root_.pitfall.PitIncOverflowIntKt.decr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I" _root_.pitfall.PitIncOverflowIntKt.decrWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I" _root_.pitfall.PitIncOverflowIntKt.incr

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I" _root_.pitfall.PitIncOverflowIntKt.incrMax

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I" _root_.pitfall.PitIncOverflowIntKt.incrMin

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I" _root_.pitfall.PitIncOverflowIntKt.incrTwice

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I" _root_.pitfall.PitIncOverflowIntKt.incrWide

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I" _root_.pitfall.PitIncOverflowIntKt.postIncr

-- tv-method: "pitfall.PitIncOverflowIntKt#decr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.decr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decr(I)I" _root_.pitfall.PitIncOverflowIntKt.decr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#decrWide(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.decrWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#decrWide(I)I" _root_.pitfall.PitIncOverflowIntKt.decrWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#incr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.incr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incr(I)I" _root_.pitfall.PitIncOverflowIntKt.incr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#incrMax(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.incrMax.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMax(I)I" _root_.pitfall.PitIncOverflowIntKt.incrMax [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#incrMin(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.incrMin.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrMin(I)I" _root_.pitfall.PitIncOverflowIntKt.incrMin [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#incrTwice(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.incrTwice.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrTwice(I)I" _root_.pitfall.PitIncOverflowIntKt.incrTwice [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#incrWide(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.incrWide.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#incrWide(I)I" _root_.pitfall.PitIncOverflowIntKt.incrWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitIncOverflowIntKt#postIncr(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem pitfall.PitIncOverflowIntKt.postIncr.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitIncOverflowIntKt#postIncr(I)I" _root_.pitfall.PitIncOverflowIntKt.postIncr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
