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

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#dense(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#denseWide(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#grouped(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#holes(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#longSelector(J)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#offset(I)I"

achates_tv_select_ordered (achates_tv_ir% _root_.Ir.doc "methods") "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_metadata_source (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata_visit _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")
achates_tv_metadata _root_.Ir.doc "entries" (achates_tv_ir% _root_.Ir.doc "entries")

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#dense(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#denseWide(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#grouped(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#holes(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#longSelector(J)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#offset(I)I"

achates_tv_reached_record (achates_tv_ir% _root_.Ir.doc "doc") "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#afterSwitch(I)I:0" ["spec.TableSwitchKt#afterSwitch(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0") "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I" (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I" (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0") "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#afterSwitch(I)I:0") "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#dense(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#dense(I)I:0" ["spec.TableSwitchKt#dense(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0") "spec.TableSwitchKt#dense(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#dense(I)I") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#dense(I)I" (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#dense(I)I" (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#dense(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#dense(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#dense(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0") "spec.TableSwitchKt#dense(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#dense(I)I:0") "spec.TableSwitchKt#dense(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#dense(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#denseWide(I)I:0" ["spec.TableSwitchKt#denseWide(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0") "spec.TableSwitchKt#denseWide(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I" (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I" (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0") "spec.TableSwitchKt#denseWide(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#denseWide(I)I:0") "spec.TableSwitchKt#denseWide(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#grouped(I)I:0" ["spec.TableSwitchKt#grouped(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0") "spec.TableSwitchKt#grouped(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I" (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I" (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0") "spec.TableSwitchKt#grouped(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#grouped(I)I:0") "spec.TableSwitchKt#grouped(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#holes(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#holes(I)I:0" ["spec.TableSwitchKt#holes(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0") "spec.TableSwitchKt#holes(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#holes(I)I") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#holes(I)I" (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#holes(I)I" (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#holes(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#holes(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#holes(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0") "spec.TableSwitchKt#holes(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#holes(I)I:0") "spec.TableSwitchKt#holes(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#holes(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#longSelector(J)I:0" ["spec.TableSwitchKt#longSelector(J)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0") "spec.TableSwitchKt#longSelector(J)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I" (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I" (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0") "spec.TableSwitchKt#longSelector(J)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#longSelector(J)I:0") "spec.TableSwitchKt#longSelector(J)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#offset(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#offset(I)I:0" ["spec.TableSwitchKt#offset(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0") "spec.TableSwitchKt#offset(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#offset(I)I") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#offset(I)I" (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#offset(I)I" (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#offset(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#offset(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#offset(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0") "spec.TableSwitchKt#offset(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#offset(I)I:0") "spec.TableSwitchKt#offset(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#offset(I)I"

achates_tv_activation_root _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_active_leaf "active:spec.TableSwitchKt#viaBreak(I)I:0" ["spec.TableSwitchKt#viaBreak(I)I"]

achates_tv_order_key (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0") 0

achates_tv_order (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_reached_member (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0") "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_call_record_subset (achates_tv_record% _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_reached_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_reached_index (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_activation_included _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I" (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_activation_complete _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I" (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_reads _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_empty_reads _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_route_record _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_route_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_scalar_row (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0") "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_scalar_part (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0")

achates_tv_scalar_frame (achates_tv_ir% _root_.Ir.doc "doc") (achates_tv_active% "active:spec.TableSwitchKt#viaBreak(I)I:0") "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_words _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I"

achates_tv_source (achates_tv_ir% _root_.Ir.doc "methods")

achates_tv_source (achates_tv_ir% _root_.Ir.doc "constants")

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I" _root_.spec.TableSwitchKt.afterSwitch

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#dense(I)I" _root_.spec.TableSwitchKt.dense

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I" _root_.spec.TableSwitchKt.denseWide

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I" _root_.spec.TableSwitchKt.grouped

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#holes(I)I" _root_.spec.TableSwitchKt.holes

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I" _root_.spec.TableSwitchKt.longSelector

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#offset(I)I" _root_.spec.TableSwitchKt.offset

achates_tv_scalar_entry _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I" _root_.spec.TableSwitchKt.viaBreak

-- tv-method: "spec.TableSwitchKt#afterSwitch(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.afterSwitch.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#afterSwitch(I)I" _root_.spec.TableSwitchKt.afterSwitch [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#dense(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.dense.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#dense(I)I" _root_.spec.TableSwitchKt.dense [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#denseWide(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.denseWide.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#denseWide(I)I" _root_.spec.TableSwitchKt.denseWide [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#grouped(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.grouped.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#grouped(I)I" _root_.spec.TableSwitchKt.grouped [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#holes(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.holes.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#holes(I)I" _root_.spec.TableSwitchKt.holes [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#longSelector(J)I"
-- tv-kinds: expr.const,expr.conv,expr.load,op.l2i,place.local,stmt.assign,stmt.return,stmt.switch,type.I,type.J
-- tv-covered: yes
theorem spec.TableSwitchKt.longSelector.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#longSelector(J)I" _root_.spec.TableSwitchKt.longSelector [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#offset(I)I"
-- tv-kinds: expr.const,expr.load,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.offset.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#offset(I)I" _root_.spec.TableSwitchKt.offset [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv

-- tv-method: "spec.TableSwitchKt#viaBreak(I)I"
-- tv-kinds: expr.binop,expr.const,expr.load,op.iadd,op.imul,place.local,stmt.assign,stmt.return,stmt.switch,type.I
-- tv-covered: yes
theorem spec.TableSwitchKt.viaBreak.tv : _root_.Sem.tv _root_.Ir.doc "spec.TableSwitchKt#viaBreak(I)I" _root_.spec.TableSwitchKt.viaBreak [] [.clinitOk, .noStackOverflow, .noOom] := by
  achates_tv
