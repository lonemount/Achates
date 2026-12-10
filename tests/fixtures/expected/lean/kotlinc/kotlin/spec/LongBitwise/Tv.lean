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

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 2 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 6 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 10 2

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 4 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 4

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 8 8

achates_tv_order_merge (achates_tv_ir% _root_.Ir.doc "methods") 0 16

achates_tv_order (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_writer_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_order (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#and(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#not(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#or(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#setSign(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#and(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#not(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#or(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#setSign(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#and(JJ)J:0" ["spec.LongBitwiseKt#and(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0") "spec.LongBitwiseKt#and(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0") "spec.LongBitwiseKt#and(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#and(JJ)J:0") "spec.LongBitwiseKt#and(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#andInt(JI)J:0" ["spec.LongBitwiseKt#andInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0") "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J" (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J" (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0") "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andInt(JI)J:0") "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#andNot(JJ)J:0" ["spec.LongBitwiseKt#andNot(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0") "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0") "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#andNot(JJ)J:0") "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#maskHigh32(J)J:0" ["spec.LongBitwiseKt#maskHigh32(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0") "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0") "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskHigh32(J)J:0") "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#maskLow32(J)J:0" ["spec.LongBitwiseKt#maskLow32(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0") "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0") "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#maskLow32(J)J:0") "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#mixed(JJJ)J:0" ["spec.LongBitwiseKt#mixed(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0") "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0") "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#mixed(JJJ)J:0") "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#not(J)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#not(J)J:0" ["spec.LongBitwiseKt#not(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0") "spec.LongBitwiseKt#not(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#not(J)J") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#not(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#not(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#not(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#not(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#not(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0") "spec.LongBitwiseKt#not(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#not(J)J:0") "spec.LongBitwiseKt#not(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#not(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#or(JJ)J:0" ["spec.LongBitwiseKt#or(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0") "spec.LongBitwiseKt#or(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0") "spec.LongBitwiseKt#or(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#or(JJ)J:0") "spec.LongBitwiseKt#or(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#orInt(IJ)J:0" ["spec.LongBitwiseKt#orInt(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0") "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0") "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#orInt(IJ)J:0") "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#setSign(J)J:0" ["spec.LongBitwiseKt#setSign(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0") "spec.LongBitwiseKt#setSign(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J" (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0") "spec.LongBitwiseKt#setSign(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#setSign(J)J:0") "spec.LongBitwiseKt#setSign(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#xor(JJ)J:0" ["spec.LongBitwiseKt#xor(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0") "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J" (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0") "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xor(JJ)J:0") "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_active_leaf "active:spec.LongBitwiseKt#xorInt(JI)J:0" ["spec.LongBitwiseKt#xorInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0") "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J" (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J" (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0") "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwiseKt#xorInt(JI)J:0") "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J" _root_.spec.LongBitwiseKt.and

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J" _root_.spec.LongBitwiseKt.andInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J" _root_.spec.LongBitwiseKt.andNot

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J" _root_.spec.LongBitwiseKt.maskHigh32

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J" _root_.spec.LongBitwiseKt.maskLow32

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J" _root_.spec.LongBitwiseKt.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#not(J)J" _root_.spec.LongBitwiseKt.not

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J" _root_.spec.LongBitwiseKt.or

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J" _root_.spec.LongBitwiseKt.orInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J" _root_.spec.LongBitwiseKt.setSign

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J" _root_.spec.LongBitwiseKt.xor

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J" _root_.spec.LongBitwiseKt.xorInt

-- tv-method: "spec.LongBitwiseKt#and(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.and.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#and(JJ)J" _root_.spec.LongBitwiseKt.and [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#andInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.andInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#andInt(JI)J" _root_.spec.LongBitwiseKt.andInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#andNot(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.andNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#andNot(JJ)J" _root_.spec.LongBitwiseKt.andNot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#maskHigh32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.maskHigh32.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#maskHigh32(J)J" _root_.spec.LongBitwiseKt.maskHigh32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#maskLow32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.maskLow32.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#maskLow32(J)J" _root_.spec.LongBitwiseKt.maskLow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#mixed(JJJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,op.lor,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#mixed(JJJ)J" _root_.spec.LongBitwiseKt.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#not(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.not.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#not(J)J" _root_.spec.LongBitwiseKt.not [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#or(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.or.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#or(JJ)J" _root_.spec.LongBitwiseKt.or [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#orInt(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.orInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#orInt(IJ)J" _root_.spec.LongBitwiseKt.orInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#setSign(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.setSign.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#setSign(J)J" _root_.spec.LongBitwiseKt.setSign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#xor(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.xor.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#xor(JJ)J" _root_.spec.LongBitwiseKt.xor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwiseKt#xorInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongBitwiseKt.xorInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwiseKt#xorInt(JI)J" _root_.spec.LongBitwiseKt.xorInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
