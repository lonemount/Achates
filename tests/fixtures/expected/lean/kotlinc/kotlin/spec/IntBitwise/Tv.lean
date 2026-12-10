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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#and(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#andNot(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#mixed(III)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#not(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#or(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#setBit(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.IntBitwiseKt#xor(II)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#and(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#andNot(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#mixed(III)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#not(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#or(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#setBit(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.IntBitwiseKt#xor(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#and(II)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#and(II)I:0" ["spec.IntBitwiseKt#and(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0") "spec.IntBitwiseKt#and(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#and(II)I") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#and(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#and(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#and(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#and(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#and(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0") "spec.IntBitwiseKt#and(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#and(II)I:0") "spec.IntBitwiseKt#and(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#and(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#andNot(II)I:0" ["spec.IntBitwiseKt#andNot(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0") "spec.IntBitwiseKt#andNot(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0") "spec.IntBitwiseKt#andNot(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#andNot(II)I:0") "spec.IntBitwiseKt#andNot(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#maskLow(I)I:0" ["spec.IntBitwiseKt#maskLow(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0") "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0") "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskLow(I)I:0") "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#maskSign(I)I:0" ["spec.IntBitwiseKt#maskSign(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0") "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0") "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#maskSign(I)I:0") "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#mixed(III)I:0" ["spec.IntBitwiseKt#mixed(III)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0") "spec.IntBitwiseKt#mixed(III)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I" (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I" (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0") "spec.IntBitwiseKt#mixed(III)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#mixed(III)I:0") "spec.IntBitwiseKt#mixed(III)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#not(I)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#not(I)I:0" ["spec.IntBitwiseKt#not(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0") "spec.IntBitwiseKt#not(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#not(I)I") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#not(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#not(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#not(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#not(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#not(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0") "spec.IntBitwiseKt#not(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#not(I)I:0") "spec.IntBitwiseKt#not(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#not(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#or(II)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#or(II)I:0" ["spec.IntBitwiseKt#or(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0") "spec.IntBitwiseKt#or(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#or(II)I") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#or(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#or(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#or(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#or(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#or(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0") "spec.IntBitwiseKt#or(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#or(II)I:0") "spec.IntBitwiseKt#or(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#or(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#setBit(I)I:0" ["spec.IntBitwiseKt#setBit(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0") "spec.IntBitwiseKt#setBit(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I" (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0") "spec.IntBitwiseKt#setBit(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#setBit(I)I:0") "spec.IntBitwiseKt#setBit(I)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I"

achates_tv_active_leaf "active:spec.IntBitwiseKt#xor(II)I:0" ["spec.IntBitwiseKt#xor(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0") "spec.IntBitwiseKt#xor(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I" (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I"

achates_tv_route_record _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0") "spec.IntBitwiseKt#xor(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.IntBitwiseKt#xor(II)I:0") "spec.IntBitwiseKt#xor(II)I"

achates_tv_words _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#and(II)I" _root_.spec.IntBitwiseKt.and

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I" _root_.spec.IntBitwiseKt.andNot

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I" _root_.spec.IntBitwiseKt.maskLow

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I" _root_.spec.IntBitwiseKt.maskSign

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I" _root_.spec.IntBitwiseKt.mixed

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#not(I)I" _root_.spec.IntBitwiseKt.not

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#or(II)I" _root_.spec.IntBitwiseKt.or

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I" _root_.spec.IntBitwiseKt.setBit

achates_tv_scalar_entry _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I" _root_.spec.IntBitwiseKt.xor

-- tv-method: "spec.IntBitwiseKt#and(II)I"
-- tv-kinds: expr.binop,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.and.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#and(II)I" _root_.spec.IntBitwiseKt.and [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#andNot(II)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.andNot.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#andNot(II)I" _root_.spec.IntBitwiseKt.andNot [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#maskLow(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.maskLow.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#maskLow(I)I" _root_.spec.IntBitwiseKt.maskLow [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#maskSign(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.maskSign.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#maskSign(I)I" _root_.spec.IntBitwiseKt.maskSign [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#mixed(III)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iand,op.ior,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.mixed.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#mixed(III)I" _root_.spec.IntBitwiseKt.mixed [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#not(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.not.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#not(I)I" _root_.spec.IntBitwiseKt.not [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#or(II)I"
-- tv-kinds: expr.binop,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.or.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#or(II)I" _root_.spec.IntBitwiseKt.or [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#setBit(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.ior,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.setBit.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#setBit(I)I" _root_.spec.IntBitwiseKt.setBit [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.IntBitwiseKt#xor(II)I"
-- tv-kinds: expr.binop,expr.load,op.ixor,place.local,stmt.return,type.I
-- tv-covered: yes
theorem spec.IntBitwiseKt.xor.tv : _root_.Sem.tv _root_.Ir.doc "spec.IntBitwiseKt#xor(II)I" _root_.spec.IntBitwiseKt.xor [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
