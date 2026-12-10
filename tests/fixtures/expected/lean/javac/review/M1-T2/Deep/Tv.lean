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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#both64(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#divBoth(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#divDeep(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#negChain(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#sum1000(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#sum500(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#tempName(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#tempTaken(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "p.Deep#tempTwo(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#both64(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#divBoth(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#divDeep(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#negChain(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#sum1000(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#sum500(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#tempName(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#tempTaken(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "p.Deep#tempTwo(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#both64(I)I"

achates_tv_active_leaf "active:p.Deep#both64(I)I:0" ["p.Deep#both64(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#both64(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#both64(I)I:0") "p.Deep#both64(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#both64(I)I") (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#both64(I)I:0") (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#both64(I)I" (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#both64(I)I" (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#both64(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#both64(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#both64(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#both64(I)I:0") "p.Deep#both64(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#both64(I)I:0") (achates_tv_active% "active:p.Deep#both64(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#both64(I)I:0") "p.Deep#both64(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#both64(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#divBoth(I)I"

achates_tv_active_leaf "active:p.Deep#divBoth(I)I:0" ["p.Deep#divBoth(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#divBoth(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#divBoth(I)I:0") "p.Deep#divBoth(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#divBoth(I)I") (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divBoth(I)I:0") (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#divBoth(I)I" (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#divBoth(I)I" (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#divBoth(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#divBoth(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#divBoth(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divBoth(I)I:0") "p.Deep#divBoth(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divBoth(I)I:0") (achates_tv_active% "active:p.Deep#divBoth(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divBoth(I)I:0") "p.Deep#divBoth(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#divBoth(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#divDeep(II)I"

achates_tv_active_leaf "active:p.Deep#divDeep(II)I:0" ["p.Deep#divDeep(II)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#divDeep(II)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#divDeep(II)I:0") "p.Deep#divDeep(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#divDeep(II)I") (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divDeep(II)I:0") (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#divDeep(II)I" (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#divDeep(II)I" (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#divDeep(II)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#divDeep(II)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#divDeep(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divDeep(II)I:0") "p.Deep#divDeep(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divDeep(II)I:0") (achates_tv_active% "active:p.Deep#divDeep(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#divDeep(II)I:0") "p.Deep#divDeep(II)I"

achates_tv_words _root_.Ir.doc "p.Deep#divDeep(II)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#negChain(I)I"

achates_tv_active_leaf "active:p.Deep#negChain(I)I:0" ["p.Deep#negChain(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#negChain(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#negChain(I)I:0") "p.Deep#negChain(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#negChain(I)I") (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negChain(I)I:0") (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#negChain(I)I" (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#negChain(I)I" (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#negChain(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#negChain(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#negChain(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negChain(I)I:0") "p.Deep#negChain(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negChain(I)I:0") (achates_tv_active% "active:p.Deep#negChain(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#negChain(I)I:0") "p.Deep#negChain(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#negChain(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#sum1000(I)I"

achates_tv_active_leaf "active:p.Deep#sum1000(I)I:0" ["p.Deep#sum1000(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#sum1000(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#sum1000(I)I:0") "p.Deep#sum1000(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#sum1000(I)I") (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum1000(I)I:0") (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#sum1000(I)I" (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#sum1000(I)I" (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#sum1000(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#sum1000(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#sum1000(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum1000(I)I:0") "p.Deep#sum1000(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum1000(I)I:0") (achates_tv_active% "active:p.Deep#sum1000(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum1000(I)I:0") "p.Deep#sum1000(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#sum1000(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#sum500(I)I"

achates_tv_active_leaf "active:p.Deep#sum500(I)I:0" ["p.Deep#sum500(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#sum500(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#sum500(I)I:0") "p.Deep#sum500(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#sum500(I)I") (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum500(I)I:0") (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#sum500(I)I" (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#sum500(I)I" (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#sum500(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#sum500(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#sum500(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum500(I)I:0") "p.Deep#sum500(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum500(I)I:0") (achates_tv_active% "active:p.Deep#sum500(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#sum500(I)I:0") "p.Deep#sum500(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#sum500(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#tempName(I)I"

achates_tv_active_leaf "active:p.Deep#tempName(I)I:0" ["p.Deep#tempName(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#tempName(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#tempName(I)I:0") "p.Deep#tempName(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#tempName(I)I") (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempName(I)I:0") (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#tempName(I)I" (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#tempName(I)I" (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#tempName(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#tempName(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#tempName(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempName(I)I:0") "p.Deep#tempName(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempName(I)I:0") (achates_tv_active% "active:p.Deep#tempName(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempName(I)I:0") "p.Deep#tempName(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#tempName(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#tempTaken(I)I"

achates_tv_active_leaf "active:p.Deep#tempTaken(I)I:0" ["p.Deep#tempTaken(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#tempTaken(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#tempTaken(I)I:0") "p.Deep#tempTaken(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#tempTaken(I)I") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#tempTaken(I)I" (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#tempTaken(I)I" (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#tempTaken(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#tempTaken(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#tempTaken(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0") "p.Deep#tempTaken(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTaken(I)I:0") "p.Deep#tempTaken(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#tempTaken(I)I"

achates_tv_activation_root _root_.Ir.doc "p.Deep#tempTwo(I)I"

achates_tv_active_leaf "active:p.Deep#tempTwo(I)I:0" ["p.Deep#tempTwo(I)I"]

achates_tv_order_key (achates_tv_active% "active:p.Deep#tempTwo(I)I:0") 0

achates_tv_order (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:p.Deep#tempTwo(I)I:0") "p.Deep#tempTwo(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "p.Deep#tempTwo(I)I") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_activation_included _root_.Ir.doc "p.Deep#tempTwo(I)I" (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "p.Deep#tempTwo(I)I" (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_reads _root_.Ir.doc "p.Deep#tempTwo(I)I"

achates_tv_empty_reads _root_.Ir.doc "p.Deep#tempTwo(I)I"

achates_tv_route_record _root_.Ir.doc "p.Deep#tempTwo(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0") "p.Deep#tempTwo(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:p.Deep#tempTwo(I)I:0") "p.Deep#tempTwo(I)I"

achates_tv_words _root_.Ir.doc "p.Deep#tempTwo(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#both64(I)I" _root_.p.Deep.both64

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#divBoth(I)I" _root_.p.Deep.divBoth

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#divDeep(II)I" _root_.p.Deep.divDeep

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#negChain(I)I" _root_.p.Deep.negChain

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#sum1000(I)I" _root_.p.Deep.sum1000

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#sum500(I)I" _root_.p.Deep.sum500

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#tempName(I)I" _root_.p.Deep.tempName

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#tempTaken(I)I" _root_.p.Deep.tempTaken

achates_tv_scalar_entry _root_.Ir.doc "p.Deep#tempTwo(I)I" _root_.p.Deep.tempTwo

-- tv-method: "p.Deep#both64(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.both64.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#both64(I)I" _root_.p.Deep.both64 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#divBoth(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.divBoth.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#divBoth(I)I" _root_.p.Deep.divBoth [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#divDeep(II)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,op.idiv,place.local,stmt.assign,stmt.check.divisor,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.divDeep.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#divDeep(II)I" _root_.p.Deep.divDeep [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#negChain(I)I"
-- tv-kinds: expr.load,expr.unop,op.ineg,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.negChain.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#negChain(I)I" _root_.p.Deep.negChain [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#sum1000(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.sum1000.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#sum1000(I)I" _root_.p.Deep.sum1000 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#sum500(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.sum500.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#sum500(I)I" _root_.p.Deep.sum500 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#tempName(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.tempName.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#tempName(I)I" _root_.p.Deep.tempName [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#tempTaken(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.tempTaken.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#tempTaken(I)I" _root_.p.Deep.tempTaken [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "p.Deep#tempTwo(I)I"
-- tv-kinds: expr.binop,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem p.Deep.tempTwo.tv : _root_.Sem.tv _root_.Ir.doc "p.Deep#tempTwo(I)I" _root_.p.Deep.tempTwo [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
