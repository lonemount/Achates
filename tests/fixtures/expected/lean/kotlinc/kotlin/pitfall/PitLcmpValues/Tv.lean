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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0" ["pitfall.PitLcmpValuesKt#cmpSum(JJJ)I", "pitfall.PitLcmpValuesKt#sign3(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#cmpSum(JJJ)I:0") "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0" ["pitfall.PitLcmpValuesKt#direct(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0") "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0") "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#direct(JJ)Z:0") "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0" ["pitfall.PitLcmpValuesKt#farApart(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0") "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0") "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#farApart(JJ)Z:0") "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0" ["pitfall.PitLcmpValuesKt#sign3(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#sign3(JJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0" ["pitfall.PitLcmpValuesKt#truncOnly(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0") "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0") "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#truncOnly(JJ)I:0") "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I" "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I" "pitfall.PitLcmpValuesKt#twoWay(JJ)I" "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0" ["pitfall.PitLcmpValuesKt#sign3(JJ)I", "pitfall.PitLcmpValuesKt#twoWay(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") "pitfall.PitLcmpValuesKt#sign3(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#twoWay(JJ)I:0") "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0" ["pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0") "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0") "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaDiff(JJ)Z:0") "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0" ["pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0") "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0") "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z:0") "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" _root_.pitfall.PitLcmpValuesKt.cmpSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z" _root_.pitfall.PitLcmpValuesKt.direct

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z" _root_.pitfall.PitLcmpValuesKt.farApart

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I" _root_.pitfall.PitLcmpValuesKt.sign3

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I" _root_.pitfall.PitLcmpValuesKt.truncOnly

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I" _root_.pitfall.PitLcmpValuesKt.twoWay

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z" _root_.pitfall.PitLcmpValuesKt.viaDiff

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z" _root_.pitfall.PitLcmpValuesKt.viaTrunc

-- tv-method: "pitfall.PitLcmpValuesKt#sign3(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.sign3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#sign3(JJ)I" _root_.pitfall.PitLcmpValuesKt.sign3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.cmpSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#cmpSum(JJJ)I" _root_.pitfall.PitLcmpValuesKt.cmpSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#direct(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.direct.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#direct(JJ)Z" _root_.pitfall.PitLcmpValuesKt.direct [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#farApart(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.lsub,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.farApart.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#farApart(JJ)Z" _root_.pitfall.PitLcmpValuesKt.farApart [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#truncOnly(JJ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmplt,op.icmpne,op.l2i,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.truncOnly.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#truncOnly(JJ)I" _root_.pitfall.PitLcmpValuesKt.truncOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#twoWay(JJ)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.twoWay.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#twoWay(JJ)I" _root_.pitfall.PitLcmpValuesKt.twoWay [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.lsub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.viaDiff.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaDiff(JJ)Z" _root_.pitfall.PitLcmpValuesKt.viaDiff [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.l2i,op.lsub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValuesKt.viaTrunc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValuesKt#viaTrunc(JJ)Z" _root_.pitfall.PitLcmpValuesKt.viaTrunc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
