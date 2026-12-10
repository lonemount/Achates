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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#arrowExpr(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#breakInLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#charSwitch(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#defaultOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#earlyReturn(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#fallThrough(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#negativeKeys(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitch#sparse(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#arrowExpr(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#breakInLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#charSwitch(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#defaultOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#earlyReturn(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#fallThrough(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#negativeKeys(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitch#sparse(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#arrowExpr(I)I:0" ["spec.TvSwitch#arrowExpr(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0") "spec.TvSwitch#arrowExpr(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I" (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I" (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0") "spec.TvSwitch#arrowExpr(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#arrowExpr(I)I:0") "spec.TvSwitch#arrowExpr(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_active_leaf "active:spec.TvSwitch#blockTwoDepths(II)I:0" ["spec.TvSwitch#blockTwoDepths(II)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0") "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I" (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I" (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0") "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#blockTwoDepths(II)I:0") "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#breakInLoop(I)I:0" ["spec.TvSwitch#breakInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0") "spec.TvSwitch#breakInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I" (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I" (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0") "spec.TvSwitch#breakInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#breakInLoop(I)I:0") "spec.TvSwitch#breakInLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I"

achates_tv_active_leaf "active:spec.TvSwitch#charSwitch(C)I:0" ["spec.TvSwitch#charSwitch(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0") "spec.TvSwitch#charSwitch(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I" (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I" (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0") "spec.TvSwitch#charSwitch(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#charSwitch(C)I:0") "spec.TvSwitch#charSwitch(C)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#defaultMiddle(I)I:0" ["spec.TvSwitch#defaultMiddle(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0") "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I" (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I" (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0") "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultMiddle(I)I:0") "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#defaultOnly(I)I:0" ["spec.TvSwitch#defaultOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0") "spec.TvSwitch#defaultOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I" (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I" (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0") "spec.TvSwitch#defaultOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#defaultOnly(I)I:0") "spec.TvSwitch#defaultOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#dense(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#dense(I)I:0" ["spec.TvSwitch#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0") "spec.TvSwitch#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#dense(I)I") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#dense(I)I" (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#dense(I)I" (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#dense(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0") "spec.TvSwitch#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#dense(I)I:0") "spec.TvSwitch#dense(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#earlyReturn(I)I:0" ["spec.TvSwitch#earlyReturn(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0") "spec.TvSwitch#earlyReturn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I" (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I" (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0") "spec.TvSwitch#earlyReturn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#earlyReturn(I)I:0") "spec.TvSwitch#earlyReturn(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#fallThrough(I)I:0" ["spec.TvSwitch#fallThrough(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0") "spec.TvSwitch#fallThrough(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I" (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I" (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0") "spec.TvSwitch#fallThrough(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#fallThrough(I)I:0") "spec.TvSwitch#fallThrough(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#negativeKeys(I)I:0" ["spec.TvSwitch#negativeKeys(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0") "spec.TvSwitch#negativeKeys(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I" (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I" (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0") "spec.TvSwitch#negativeKeys(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#negativeKeys(I)I:0") "spec.TvSwitch#negativeKeys(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitch#sparse(I)I"

achates_tv_active_leaf "active:spec.TvSwitch#sparse(I)I:0" ["spec.TvSwitch#sparse(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0") "spec.TvSwitch#sparse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitch#sparse(I)I") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitch#sparse(I)I" (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitch#sparse(I)I" (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitch#sparse(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitch#sparse(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitch#sparse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0") "spec.TvSwitch#sparse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitch#sparse(I)I:0") "spec.TvSwitch#sparse(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitch#sparse(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.blockTwoDepths.loop2 "all"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 1
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 2
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 1
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 2
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 3
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 1
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 2
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 2
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.join1
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.join2
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.join2
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.join2
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitch.breakInLoop.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I" _root_.spec.TvSwitch.arrowExpr

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I" _root_.spec.TvSwitch.blockTwoDepths

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I" _root_.spec.TvSwitch.breakInLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I" _root_.spec.TvSwitch.charSwitch

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I" _root_.spec.TvSwitch.defaultMiddle

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I" _root_.spec.TvSwitch.defaultOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#dense(I)I" _root_.spec.TvSwitch.dense

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I" _root_.spec.TvSwitch.earlyReturn

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I" _root_.spec.TvSwitch.fallThrough

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I" _root_.spec.TvSwitch.negativeKeys

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitch#sparse(I)I" _root_.spec.TvSwitch.sparse

-- tv-method: "spec.TvSwitch#arrowExpr(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.arrowExpr.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#arrowExpr(I)I" _root_.spec.TvSwitch.arrowExpr [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#blockTwoDepths(II)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.iand,op.icmpeq,op.icmpge,op.icmpgt,place.local,stmt.assign,stmt.block,stmt.break,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.blockTwoDepths.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#blockTwoDepths(II)I" _root_.spec.TvSwitch.blockTwoDepths [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#breakInLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.block,stmt.break,stmt.check.divisor,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.breakInLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#breakInLoop(I)I" _root_.spec.TvSwitch.breakInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#charSwitch(C)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,stmt.switch,type.C,type.I
-- tv-covered: yes
theorem spec.TvSwitch.charSwitch.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#charSwitch(C)I" _root_.spec.TvSwitch.charSwitch [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#defaultMiddle(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.defaultMiddle.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#defaultMiddle(I)I" _root_.spec.TvSwitch.defaultMiddle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#defaultOnly(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.defaultOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#defaultOnly(I)I" _root_.spec.TvSwitch.defaultOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#dense(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.dense.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#dense(I)I" _root_.spec.TvSwitch.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#earlyReturn(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.earlyReturn.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#earlyReturn(I)I" _root_.spec.TvSwitch.earlyReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#fallThrough(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.block,stmt.break,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.fallThrough.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#fallThrough(I)I" _root_.spec.TvSwitch.fallThrough [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#negativeKeys(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.negativeKeys.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#negativeKeys(I)I" _root_.spec.TvSwitch.negativeKeys [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitch#sparse(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitch.sparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitch#sparse(I)I" _root_.spec.TvSwitch.sparse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
