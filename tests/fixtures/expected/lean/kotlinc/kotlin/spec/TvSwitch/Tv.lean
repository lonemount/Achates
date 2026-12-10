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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#grouped(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TvSwitchKt#sparse(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#grouped(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TvSwitchKt#sparse(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#breakInLoop(I)I:0" ["spec.TvSwitchKt#breakInLoop(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0") "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I" (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I" (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0") "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#breakInLoop(I)I:0") "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#charSwitch(C)I:0" ["spec.TvSwitchKt#charSwitch(C)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0") "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I" (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I" (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0") "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#charSwitch(C)I:0") "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#defaultMiddle(I)I:0" ["spec.TvSwitchKt#defaultMiddle(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0") "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I" (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I" (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0") "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultMiddle(I)I:0") "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#defaultOnly(I)I:0" ["spec.TvSwitchKt#defaultOnly(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0") "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I" (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I" (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0") "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#defaultOnly(I)I:0") "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#dense(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#dense(I)I:0" ["spec.TvSwitchKt#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0") "spec.TvSwitchKt#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#dense(I)I") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#dense(I)I" (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#dense(I)I" (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#dense(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0") "spec.TvSwitchKt#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#dense(I)I:0") "spec.TvSwitchKt#dense(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#earlyReturn(I)I:0" ["spec.TvSwitchKt#earlyReturn(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0") "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I" (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I" (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0") "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#earlyReturn(I)I:0") "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#grouped(I)I:0" ["spec.TvSwitchKt#grouped(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0") "spec.TvSwitchKt#grouped(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I" (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I" (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0") "spec.TvSwitchKt#grouped(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#grouped(I)I:0") "spec.TvSwitchKt#grouped(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#negativeKeys(I)I:0" ["spec.TvSwitchKt#negativeKeys(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0") "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I" (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I" (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0") "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#negativeKeys(I)I:0") "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I"

achates_tv_active_leaf "active:spec.TvSwitchKt#sparse(I)I:0" ["spec.TvSwitchKt#sparse(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0") "spec.TvSwitchKt#sparse(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I" (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I" (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0") "spec.TvSwitchKt#sparse(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TvSwitchKt#sparse(I)I:0") "spec.TvSwitchKt#sparse(I)I"

achates_tv_words _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I"

achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 0
achates_tv_component_member_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 1
achates_tv_component_layout_begin (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 0
achates_tv_component_layout_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 1
achates_tv_component_layout_finish (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 2
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 0
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 0
achates_tv_component_dependencies_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 1
achates_tv_component_step_at (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 1
achates_tv_fixed_point (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0
achates_tv_fixed_point_member (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.join1
achates_tv_fixed_point_equation (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.join1
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0
achates_tv_packed_step (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.join1
achates_tv_helper_scope (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 "excluded"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 "loop"
achates_tv_helper_order_reached (achates_tv_ir% _root_.Ir.doc "doc") _root_.spec.TvSwitchKt.breakInLoop.loop0 "all"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I" _root_.spec.TvSwitchKt.breakInLoop

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I" _root_.spec.TvSwitchKt.charSwitch

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I" _root_.spec.TvSwitchKt.defaultMiddle

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I" _root_.spec.TvSwitchKt.defaultOnly

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#dense(I)I" _root_.spec.TvSwitchKt.dense

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I" _root_.spec.TvSwitchKt.earlyReturn

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I" _root_.spec.TvSwitchKt.grouped

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I" _root_.spec.TvSwitchKt.negativeKeys

achates_tv_scalar_entry _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I" _root_.spec.TvSwitchKt.sparse

-- tv-method: "spec.TvSwitchKt#breakInLoop(I)I"
-- tv-kinds: cond.cmp,expr.binop,expr.const,expr.load,op.iadd,op.icmpge,op.irem,place.local,stmt.assign,stmt.break,stmt.check.divisor,stmt.continue,stmt.if,stmt.loop,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.breakInLoop.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#breakInLoop(I)I" _root_.spec.TvSwitchKt.breakInLoop [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#charSwitch(C)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.ofChar,place.local,stmt.assign,stmt.return,stmt.switch,type.C,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.charSwitch.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#charSwitch(C)I" _root_.spec.TvSwitchKt.charSwitch [] [(.inRange 0), .clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#defaultMiddle(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.defaultMiddle.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#defaultMiddle(I)I" _root_.spec.TvSwitchKt.defaultMiddle [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#defaultOnly(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,place.local,stmt.assign,stmt.return,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.defaultOnly.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#defaultOnly(I)I" _root_.spec.TvSwitchKt.defaultOnly [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#dense(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.dense.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#dense(I)I" _root_.spec.TvSwitchKt.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#earlyReturn(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.earlyReturn.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#earlyReturn(I)I" _root_.spec.TvSwitchKt.earlyReturn [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#grouped(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.grouped.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#grouped(I)I" _root_.spec.TvSwitchKt.grouped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#negativeKeys(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.negativeKeys.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#negativeKeys(I)I" _root_.spec.TvSwitchKt.negativeKeys [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TvSwitchKt#sparse(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TvSwitchKt.sparse.tv : _root_.Sem.tv _root_.Ir.doc "spec.TvSwitchKt#sparse(I)I" _root_.spec.TvSwitchKt.sparse [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
