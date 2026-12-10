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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#classify(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#scale(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#classify(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#scale(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#classify(I)I:0" ["tricky.KtWhenIntKt#classify(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0") "tricky.KtWhenIntKt#classify(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0") "tricky.KtWhenIntKt#classify(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#classify(I)I:0") "tricky.KtWhenIntKt#classify(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#daysIn(I)I:0" ["tricky.KtWhenIntKt#daysIn(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0") "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0") "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#daysIn(I)I:0") "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#longKey(I)J:0" ["tricky.KtWhenIntKt#longKey(I)J"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0") "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J" (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J" (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0") "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#longKey(I)J:0") "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#nameOf(I)I:0" ["tricky.KtWhenIntKt#nameOf(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0") "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0") "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#nameOf(I)I:0") "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#negKey(I)I:0" ["tricky.KtWhenIntKt#negKey(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0") "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0") "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#negKey(I)I:0") "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#scale(I)I:0" ["tricky.KtWhenIntKt#scale(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0") "tricky.KtWhenIntKt#scale(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0") "tricky.KtWhenIntKt#scale(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#scale(I)I:0") "tricky.KtWhenIntKt#scale(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#sparseKey(I)I:0" ["tricky.KtWhenIntKt#sparseKey(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0") "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0") "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#sparseKey(I)I:0") "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I"

achates_tv_activation_root _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_active_leaf "active:tricky.KtWhenIntKt#whenInLoop(I)I:0" ["tricky.KtWhenIntKt#whenInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0") "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I" (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0") "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:tricky.KtWhenIntKt#whenInLoop(I)I:0") "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_words _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.tricky.KtWhenIntKt.whenInLoop.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I" _root_.tricky.KtWhenIntKt.classify

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I" _root_.tricky.KtWhenIntKt.daysIn

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J" _root_.tricky.KtWhenIntKt.longKey

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I" _root_.tricky.KtWhenIntKt.nameOf

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I" _root_.tricky.KtWhenIntKt.negKey

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I" _root_.tricky.KtWhenIntKt.scale

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I" _root_.tricky.KtWhenIntKt.sparseKey

achates_tv_scalar_entry _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I" _root_.tricky.KtWhenIntKt.whenInLoop

-- tv-method: "tricky.KtWhenIntKt#classify(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.classify.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#classify(I)I" _root_.tricky.KtWhenIntKt.classify [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#daysIn(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.daysIn.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#daysIn(I)I" _root_.tricky.KtWhenIntKt.daysIn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#longKey(I)J"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem tricky.KtWhenIntKt.longKey.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#longKey(I)J" _root_.tricky.KtWhenIntKt.longKey [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#nameOf(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.nameOf.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#nameOf(I)I" _root_.tricky.KtWhenIntKt.nameOf [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#negKey(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.negKey.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#negKey(I)I" _root_.tricky.KtWhenIntKt.negKey [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#scale(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.scale.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#scale(I)I" _root_.tricky.KtWhenIntKt.scale [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#sparseKey(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.sparseKey.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#sparseKey(I)I" _root_.tricky.KtWhenIntKt.sparseKey [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "tricky.KtWhenIntKt#whenInLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem tricky.KtWhenIntKt.whenInLoop.tv : _root_.Sem.tv _root_.Ir.doc "tricky.KtWhenIntKt#whenInLoop(I)I" _root_.tricky.KtWhenIntKt.whenInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
