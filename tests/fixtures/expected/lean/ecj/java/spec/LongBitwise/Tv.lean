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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#and(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#andInt(JI)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#andNot(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#maskHigh32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#maskLow32(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#mixed(JJJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#not(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#or(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#orInt(IJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#setSign(J)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#xor(JJ)J"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.LongBitwise#xorInt(JI)J"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#and(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#andInt(JI)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#andNot(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#maskHigh32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#maskLow32(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#mixed(JJJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#not(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#or(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#orInt(IJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#setSign(J)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#xor(JJ)J"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.LongBitwise#xorInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#and(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwise#and(JJ)J:0" ["spec.LongBitwise#and(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0") "spec.LongBitwise#and(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#and(JJ)J") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#and(JJ)J" (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#and(JJ)J" (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#and(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#and(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#and(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0") "spec.LongBitwise#and(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#and(JJ)J:0") "spec.LongBitwise#and(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#and(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#andInt(JI)J"

achates_tv_active_leaf "active:spec.LongBitwise#andInt(JI)J:0" ["spec.LongBitwise#andInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0") "spec.LongBitwise#andInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#andInt(JI)J") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#andInt(JI)J" (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#andInt(JI)J" (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#andInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#andInt(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#andInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0") "spec.LongBitwise#andInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andInt(JI)J:0") "spec.LongBitwise#andInt(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#andInt(JI)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwise#andNot(JJ)J:0" ["spec.LongBitwise#andNot(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0") "spec.LongBitwise#andNot(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J" (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J" (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0") "spec.LongBitwise#andNot(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#andNot(JJ)J:0") "spec.LongBitwise#andNot(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J"

achates_tv_active_leaf "active:spec.LongBitwise#maskHigh32(J)J:0" ["spec.LongBitwise#maskHigh32(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0") "spec.LongBitwise#maskHigh32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J" (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J" (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0") "spec.LongBitwise#maskHigh32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskHigh32(J)J:0") "spec.LongBitwise#maskHigh32(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J"

achates_tv_active_leaf "active:spec.LongBitwise#maskLow32(J)J:0" ["spec.LongBitwise#maskLow32(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0") "spec.LongBitwise#maskLow32(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J" (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J" (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0") "spec.LongBitwise#maskLow32(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#maskLow32(J)J:0") "spec.LongBitwise#maskLow32(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J"

achates_tv_active_leaf "active:spec.LongBitwise#mixed(JJJ)J:0" ["spec.LongBitwise#mixed(JJJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0") "spec.LongBitwise#mixed(JJJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J" (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J" (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0") "spec.LongBitwise#mixed(JJJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#mixed(JJJ)J:0") "spec.LongBitwise#mixed(JJJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#not(J)J"

achates_tv_active_leaf "active:spec.LongBitwise#not(J)J:0" ["spec.LongBitwise#not(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#not(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#not(J)J:0") "spec.LongBitwise#not(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#not(J)J") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#not(J)J" (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#not(J)J" (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#not(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#not(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#not(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0") "spec.LongBitwise#not(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#not(J)J:0") "spec.LongBitwise#not(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#not(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#or(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwise#or(JJ)J:0" ["spec.LongBitwise#or(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0") "spec.LongBitwise#or(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#or(JJ)J") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#or(JJ)J" (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#or(JJ)J" (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#or(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#or(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#or(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0") "spec.LongBitwise#or(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#or(JJ)J:0") "spec.LongBitwise#or(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#or(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J"

achates_tv_active_leaf "active:spec.LongBitwise#orInt(IJ)J:0" ["spec.LongBitwise#orInt(IJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0") "spec.LongBitwise#orInt(IJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J" (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J" (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0") "spec.LongBitwise#orInt(IJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#orInt(IJ)J:0") "spec.LongBitwise#orInt(IJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#setSign(J)J"

achates_tv_active_leaf "active:spec.LongBitwise#setSign(J)J:0" ["spec.LongBitwise#setSign(J)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0") "spec.LongBitwise#setSign(J)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#setSign(J)J") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#setSign(J)J" (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#setSign(J)J" (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#setSign(J)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#setSign(J)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#setSign(J)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0") "spec.LongBitwise#setSign(J)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#setSign(J)J:0") "spec.LongBitwise#setSign(J)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#setSign(J)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#xor(JJ)J"

achates_tv_active_leaf "active:spec.LongBitwise#xor(JJ)J:0" ["spec.LongBitwise#xor(JJ)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0") "spec.LongBitwise#xor(JJ)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#xor(JJ)J") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#xor(JJ)J" (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#xor(JJ)J" (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#xor(JJ)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#xor(JJ)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#xor(JJ)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0") "spec.LongBitwise#xor(JJ)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xor(JJ)J:0") "spec.LongBitwise#xor(JJ)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#xor(JJ)J"

achates_tv_activation_root _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J"

achates_tv_active_leaf "active:spec.LongBitwise#xorInt(JI)J:0" ["spec.LongBitwise#xorInt(JI)J"]

achates_tv_order_key (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0") 0

achates_tv_order (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_reached_member (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0") "spec.LongBitwise#xorInt(JI)J"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_activation_included _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J" (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_activation_complete _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J" (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_reads _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J"

achates_tv_empty_reads _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J"

achates_tv_route_record _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0") "spec.LongBitwise#xorInt(JI)J"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.LongBitwise#xorInt(JI)J:0") "spec.LongBitwise#xorInt(JI)J"

achates_tv_words _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#and(JJ)J" _root_.spec.LongBitwise.and

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#andInt(JI)J" _root_.spec.LongBitwise.andInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J" _root_.spec.LongBitwise.andNot

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J" _root_.spec.LongBitwise.maskHigh32

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J" _root_.spec.LongBitwise.maskLow32

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J" _root_.spec.LongBitwise.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#not(J)J" _root_.spec.LongBitwise.not

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#or(JJ)J" _root_.spec.LongBitwise.or

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J" _root_.spec.LongBitwise.orInt

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#setSign(J)J" _root_.spec.LongBitwise.setSign

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#xor(JJ)J" _root_.spec.LongBitwise.xor

achates_tv_scalar_entry _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J" _root_.spec.LongBitwise.xorInt

-- tv-method: "spec.LongBitwise#and(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.and.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#and(JJ)J" _root_.spec.LongBitwise.and [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#andInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.land,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongBitwise.andInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#andInt(JI)J" _root_.spec.LongBitwise.andInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#andNot(JJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.andNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#andNot(JJ)J" _root_.spec.LongBitwise.andNot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#maskHigh32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.maskHigh32.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#maskHigh32(J)J" _root_.spec.LongBitwise.maskHigh32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#maskLow32(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.maskLow32.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#maskLow32(J)J" _root_.spec.LongBitwise.maskLow32 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#mixed(JJJ)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.land,op.lor,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#mixed(JJJ)J" _root_.spec.LongBitwise.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#not(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.not.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#not(J)J" _root_.spec.LongBitwise.not [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#or(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.or.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#or(JJ)J" _root_.spec.LongBitwise.or [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#orInt(IJ)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongBitwise.orInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#orInt(IJ)J" _root_.spec.LongBitwise.orInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#setSign(J)J"
-- tv-kinds: expr.binop,expr.const,expr.load,op.lor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.setSign.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#setSign(J)J" _root_.spec.LongBitwise.setSign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#xor(JJ)J"
-- tv-kinds: expr.binop,expr.load,op.lxor,place.local,stmt.return,type.J
-- tv-covered: yes
theorem spec.LongBitwise.xor.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#xor(JJ)J" _root_.spec.LongBitwise.xor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.LongBitwise#xorInt(JI)J"
-- tv-kinds: expr.binop,expr.conv,expr.load,op.i2l,op.lxor,place.local,stmt.return,type.I,type.J
-- tv-covered: yes
theorem spec.LongBitwise.xorInt.tv : _root_.Sem.tv _root_.Ir.doc "spec.LongBitwise#xorInt(JI)J" _root_.spec.LongBitwise.xorInt [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
