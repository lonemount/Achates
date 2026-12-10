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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#and(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#andNot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#maskLow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#maskSign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#mixed(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#not(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#or(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#setBit(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwise#xor(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#and(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#andNot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#maskLow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#maskSign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#mixed(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#not(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#or(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#setBit(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwise#xor(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#and(II)I"

achates_tv_active_leaf "active:spec.IntBitwise#and(II)I:0" ["spec.IntBitwise#and(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#and(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#and(II)I:0") "spec.IntBitwise#and(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#and(II)I") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#and(II)I" (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#and(II)I" (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#and(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#and(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#and(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0") "spec.IntBitwise#and(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#and(II)I:0") "spec.IntBitwise#and(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#and(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#andNot(II)I"

achates_tv_active_leaf "active:spec.IntBitwise#andNot(II)I:0" ["spec.IntBitwise#andNot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0") "spec.IntBitwise#andNot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#andNot(II)I") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#andNot(II)I" (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#andNot(II)I" (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#andNot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#andNot(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#andNot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0") "spec.IntBitwise#andNot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#andNot(II)I:0") "spec.IntBitwise#andNot(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#andNot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#maskLow(I)I"

achates_tv_active_leaf "active:spec.IntBitwise#maskLow(I)I:0" ["spec.IntBitwise#maskLow(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0") "spec.IntBitwise#maskLow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#maskLow(I)I") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#maskLow(I)I" (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#maskLow(I)I" (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#maskLow(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#maskLow(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#maskLow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0") "spec.IntBitwise#maskLow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskLow(I)I:0") "spec.IntBitwise#maskLow(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#maskLow(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#maskSign(I)I"

achates_tv_active_leaf "active:spec.IntBitwise#maskSign(I)I:0" ["spec.IntBitwise#maskSign(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0") "spec.IntBitwise#maskSign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#maskSign(I)I") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#maskSign(I)I" (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#maskSign(I)I" (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#maskSign(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#maskSign(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#maskSign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0") "spec.IntBitwise#maskSign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#maskSign(I)I:0") "spec.IntBitwise#maskSign(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#maskSign(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#mixed(III)I"

achates_tv_active_leaf "active:spec.IntBitwise#mixed(III)I:0" ["spec.IntBitwise#mixed(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0") "spec.IntBitwise#mixed(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#mixed(III)I") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#mixed(III)I" (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#mixed(III)I" (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#mixed(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#mixed(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#mixed(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0") "spec.IntBitwise#mixed(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#mixed(III)I:0") "spec.IntBitwise#mixed(III)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#mixed(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#not(I)I"

achates_tv_active_leaf "active:spec.IntBitwise#not(I)I:0" ["spec.IntBitwise#not(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#not(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#not(I)I:0") "spec.IntBitwise#not(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#not(I)I") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#not(I)I" (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#not(I)I" (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#not(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#not(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#not(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0") "spec.IntBitwise#not(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#not(I)I:0") "spec.IntBitwise#not(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#not(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#or(II)I"

achates_tv_active_leaf "active:spec.IntBitwise#or(II)I:0" ["spec.IntBitwise#or(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#or(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#or(II)I:0") "spec.IntBitwise#or(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#or(II)I") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#or(II)I" (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#or(II)I" (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#or(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#or(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#or(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0") "spec.IntBitwise#or(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#or(II)I:0") "spec.IntBitwise#or(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#or(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#setBit(I)I"

achates_tv_active_leaf "active:spec.IntBitwise#setBit(I)I:0" ["spec.IntBitwise#setBit(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0") "spec.IntBitwise#setBit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#setBit(I)I") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#setBit(I)I" (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#setBit(I)I" (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#setBit(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#setBit(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#setBit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0") "spec.IntBitwise#setBit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#setBit(I)I:0") "spec.IntBitwise#setBit(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#setBit(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwise#xor(II)I"

achates_tv_active_leaf "active:spec.IntBitwise#xor(II)I:0" ["spec.IntBitwise#xor(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0") "spec.IntBitwise#xor(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwise#xor(II)I") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwise#xor(II)I" (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwise#xor(II)I" (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwise#xor(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwise#xor(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwise#xor(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0") "spec.IntBitwise#xor(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwise#xor(II)I:0") "spec.IntBitwise#xor(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwise#xor(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#and(II)I" _root_.spec.IntBitwise.and

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#andNot(II)I" _root_.spec.IntBitwise.andNot

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#maskLow(I)I" _root_.spec.IntBitwise.maskLow

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#maskSign(I)I" _root_.spec.IntBitwise.maskSign

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#mixed(III)I" _root_.spec.IntBitwise.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#not(I)I" _root_.spec.IntBitwise.not

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#or(II)I" _root_.spec.IntBitwise.or

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#setBit(I)I" _root_.spec.IntBitwise.setBit

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwise#xor(II)I" _root_.spec.IntBitwise.xor

-- tv-method: "spec.IntBitwise#and(II)I"
-- tv-kinds: expr.binop,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.and.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#and(II)I" _root_.spec.IntBitwise.and [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#andNot(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.andNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#andNot(II)I" _root_.spec.IntBitwise.andNot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#maskLow(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.maskLow.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#maskLow(I)I" _root_.spec.IntBitwise.maskLow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#maskSign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.maskSign.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#maskSign(I)I" _root_.spec.IntBitwise.maskSign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#mixed(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#mixed(III)I" _root_.spec.IntBitwise.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#not(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.not.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#not(I)I" _root_.spec.IntBitwise.not [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#or(II)I"
-- tv-kinds: expr.binop,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.or.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#or(II)I" _root_.spec.IntBitwise.or [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#setBit(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.setBit.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#setBit(I)I" _root_.spec.IntBitwise.setBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwise#xor(II)I"
-- tv-kinds: expr.binop,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwise.xor.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwise#xor(II)I" _root_.spec.IntBitwise.xor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
