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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I" "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I" "pitfall.PitLcmpValues#cmpSum(JJJ)I" "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0" ["pitfall.PitLcmpValues#cmpSum(JJJ)I", "pitfall.PitLcmpValues#sign3(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#cmpSum(JJJ)I:0") "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#direct(JJ)Z:0" ["pitfall.PitLcmpValues#direct(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0") "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0") "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#direct(JJ)Z:0") "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#farApart(JJ)Z:0" ["pitfall.PitLcmpValues#farApart(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0") "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0") "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#farApart(JJ)Z:0") "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#sign3(JJ)I:0" ["pitfall.PitLcmpValues#sign3(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#sign3(JJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0" ["pitfall.PitLcmpValues#truncOnly(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0") "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0") "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#truncOnly(JJ)I:0") "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_activation_edge _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I" "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_activation_reach _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I" "pitfall.PitLcmpValues#twoWay(JJ)I" "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#twoWay(JJ)I:0" ["pitfall.PitLcmpValues#sign3(JJ)I", "pitfall.PitLcmpValues#twoWay(JJ)I"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") 0

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") 1

achates_tv_order_merge (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") 0 2

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I" (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") "pitfall.PitLcmpValues#sign3(JJ)I"

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#twoWay(JJ)I:0") "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0" ["pitfall.PitLcmpValues#viaDiff(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0") "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0") "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaDiff(JJ)Z:0") "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z"

achates_tv_activation_root _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_active_leaf "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0" ["pitfall.PitLcmpValues#viaTrunc(JJ)Z"]

achates_tv_order_key (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0") 0

achates_tv_order (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_reached_member (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0") "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_activation_included _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_activation_complete _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z" (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_reads _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_empty_reads _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_route_record _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0") "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:pitfall.PitLcmpValues#viaTrunc(JJ)Z:0") "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_words _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I" _root_.pitfall.PitLcmpValues.cmpSum

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z" _root_.pitfall.PitLcmpValues.direct

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z" _root_.pitfall.PitLcmpValues.farApart

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I" _root_.pitfall.PitLcmpValues.sign3

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I" _root_.pitfall.PitLcmpValues.truncOnly

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I" _root_.pitfall.PitLcmpValues.twoWay

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z" _root_.pitfall.PitLcmpValues.viaDiff

achates_tv_scalar_entry _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z" _root_.pitfall.PitLcmpValues.viaTrunc

-- tv-method: "pitfall.PitLcmpValues#sign3(JJ)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.icmplt,op.icmpne,op.lcmp,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValues.sign3.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#sign3(JJ)I" _root_.pitfall.PitLcmpValues.sign3 [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#cmpSum(JJJ)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValues.cmpSum.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#cmpSum(JJJ)I" _root_.pitfall.PitLcmpValues.cmpSum [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#direct(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValues.direct.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#direct(JJ)Z" _root_.pitfall.PitLcmpValues.direct [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#farApart(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.lsub,op.toBool,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValues.farApart.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#farApart(JJ)Z" _root_.pitfall.PitLcmpValues.farApart [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#truncOnly(JJ)I"
-- tv-kinds: cond.cmp,expr.const,expr.conv,expr.load,op.icmplt,op.icmpne,op.l2i,place.local,stmt.if,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValues.truncOnly.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#truncOnly(JJ)I" _root_.pitfall.PitLcmpValues.truncOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#twoWay(JJ)I"
-- tv-kinds: call.static,expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,type.I,type.J
-- tv-covered: yes
theorem pitfall.PitLcmpValues.twoWay.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#twoWay(JJ)I" _root_.pitfall.PitLcmpValues.twoWay [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#viaDiff(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.lcmp,op.lsub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValues.viaDiff.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#viaDiff(JJ)Z" _root_.pitfall.PitLcmpValues.viaDiff [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "pitfall.PitLcmpValues#viaTrunc(JJ)Z"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.conv,expr.load,op.icmple,op.l2i,op.lsub,op.toBool,place.local,stmt.assign,stmt.if,stmt.return,type.I,type.J,type.Z
-- tv-covered: yes
theorem pitfall.PitLcmpValues.viaTrunc.tv : _root_.Sem.tv _root_.Ir.doc "pitfall.PitLcmpValues#viaTrunc(JJ)Z" _root_.pitfall.PitLcmpValues.viaTrunc [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
